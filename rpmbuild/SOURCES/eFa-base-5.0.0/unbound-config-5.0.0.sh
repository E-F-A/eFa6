#!/bin/sh
#-----------------------------------------------------------------------------#
# eFa 5.0.0 initial unbound-configuration script
#-----------------------------------------------------------------------------#
# Copyright (C) 2023 https://efa-project.org
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
#-----------------------------------------------------------------------------#

#-----------------------------------------------------------------------------#
# Source the settings file
#-----------------------------------------------------------------------------#
source /usr/src/eFa/eFa-settings.inc
#-----------------------------------------------------------------------------#

#-----------------------------------------------------------------------------#
# Start configuration of unbound
#-----------------------------------------------------------------------------#
echo "Configuring unbound..."

# disable validator
#sed -i "/^\tmodule-config:/ c\\\tmodule-config: \"iterator\"" /etc/unbound/unbound.conf

# Use direct root recursion by default (required for Spamhaus/URIBL/SURBL
# which block public/open DNS forwarders like 8.8.8.8 and 1.1.1.1).
cat > /etc/unbound/conf.d/forwarders.conf << 'EOF'
# EFA-NG: Direct root recursion enabled (recommended for DNSBL/RBL)
# Configure upstream forwarders or private split-DNS zones via MailWatch-NG
# (Tools & Links -> DNSBL / RBL & Unbound DNS) or /usr/sbin/eFa-DNSBL.
EOF
chmod 0644 /etc/unbound/conf.d/forwarders.conf

# Set override to prevent segfault on boot from turning on before networking is ready
mkdir -p /etc/systemd/system/unbound.service.d
echo -e "[Unit]\nAfter=network-online.target\n" > /etc/systemd/system/unbound.service.d/override.conf

echo "Configuring unbound...done"