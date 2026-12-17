Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519587;
	b=0qWcCPS7x2FZT05Rgls0PuzCJ27ErnppbidB1mwb+OG+XLVDLWtsPQzdpUNLZcN2WsS2
	 07ICp+lnMivKHYWJjHWs6p5Ef8zVUgzPeh85kTN/HxHtvFk8NGnrEQefL2q4qTnRlUOMg
	 hwDtkvXKOHl5V5zz10ArT+UWIHjvVesgKvFGrnlHZ9e92IY+Ssda3nZ+WYOnMvo+UpBzj
	 51lXiQ3NXjQeaYbZV11ZQocbPB0eyohFso6rgE9Vla+8KeWnFol2JKjb7CSesiDWwOGKY
	 RJMEFTLDSRv6vDigwHlWmYlqraeszsGjHuFgog6g1BDip+kCyQMkeJxM6F8hEIOK+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TjjHnSB3QUtwlJBQM30s4avvTyZWzqnhbQf3+VpMxkY=;
	b=mR/AdXEsZHDabzFGb+9i5ZSulORuLmJm3H8APCSsQ5rEQlB1YJHKK4T26Jt+nVeQ2QIE
	 3QZjQkqSth8Bs2u90NxX6wSGYSA9op+eQAoOd5qKDyKgCSy42gOBPNwr28KuMDtrYuUM3
	 /v66HQsojaMwnafzqK8Zuc40wqUHYtf8tNZGGpnjMNGBnIKrkH4jk6nC3t6NdKGq6S7Fs
	 3I3tmZfHmc2bjNDWDVD62+sFAKwgEO6UJ7cVr25alCoKB8zDKZ5c7rdkmFm7hk3HgGOuX
	 1omqM/+6YAifisWI/23Xz5JwBeJvS9ME32z5BQJLIE8+hEUU2gKwr9oRXuPnK6U+Arw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs9Ktdyj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57329606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57329606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs9Ktdyj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5951725e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519585; x=1798124385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjjHnSB3QUtwlJBQM30s4avvTyZWzqnhbQf3+VpMxkY=;
        b=fs9KtdyjfR2X871IpVFBAWrRdr/FNa8AcV+ASKoUP1Xk/wU85LZvef/U/b7ZFOQLjE
         1VLcJZa0tYaV9G5DAdVScsVmWybOvwoevlc+EwCMRSvoRd/BdyGAp8RQl1+m+YfoWD9r
         GdXIzs8bzZ4ha+4ZvNMaibqg++jYGBwvBhTaDUv1RSf82XiFbE4XRrl7GpYxULss6HlR
         WIdolP7wB5zSzbvuXx9WDlYoBnzmkAR9WAV4ta7YkSOfityvLE3ZFKyKx6M8LU3lZHq4
         0kQj8mYSn/tj1zdJ6qHpnsPmHgDp7o1u4sx1v15hv8PhhlSOluwMYiTTrJy8SU02Hm5c
         rhjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519585; x=1798124385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjjHnSB3QUtwlJBQM30s4avvTyZWzqnhbQf3+VpMxkY=;
        b=l40ZZrShY9G/SaPjpDVCgddNiikzRKaNRl+LagJNE8nsRpsCijdvo+It9SNOjBzjQp
         F3VR+hno//ZM8Gbthqo240fqF7PmRb/5sRc8O9zqr1KI/tUC2QHtVV7rTIq54xlPVxSB
         5FpwMimIXeG421SArw8NSYZNC4wpvwFsHZM4+CnayVtEyR6TeVCqqms2BVHkP5Sc2aFL
         rP3T04Vf6mJIlLLaVMjgDgzjQZskXF97kdwCymHG03mWIg8PMc4DowHOA5ltWvgbXysC
         nV8ukO4iHWMgu9wWl4ZahE84f4UApl6mg/gDir5d5At1VihJSi90ZGusrGqlnw+i+SP9
         Ui/Q==
X-Forwarded-Encrypted: i=1; AL+hErEu4f23Uw2tfmTa1rWjDmcgfK66XTBVM67XO7JkIUdqfustZ7gLuYbifDCnqBOcy99P/0rzNJS3BjTN0dAg@vger.kernel.org
X-Gm-Message-State: AB4q+uGaIdGDX0i4IJu6JjEDXigmgmTAy0hZI0cTtDGCQLCt8HC8boQZ
	bPeh6Rw0TZ5tlvB2QBq9c63C78gWR89AT2TOGmhzD7JZFRd5+HQ2FEZi
X-Gm-Gg: AZFdTZfrx5V+8GIYvuC287iHRWJRqcQDamOOqT31f2pekqgHfNGHKQLflOuFgfkrhmi
	h21W88geq9NfZPET5z2gPHuJUXl1nquuznUkULvXtYoxMDVTz+UxGCXAcXGOprwKfPpHeCiyXY7
	BIOwA03VE/QcGkwG0KOTGQCzjKR3JgALLmhDQlzwJDbUSezAAzYu9t9XjLMU+213cF6LnhBumlO
	bpyBAwfYr1R98BJVOAl3IlKQfHNXwUiVItw3YYB+BszLRKikgwOFB3KQbAt7GJoYTnfTndRuY/T
	9yQaI1Y1pjJknvC7GWFTSJgjmC1Nw4uJCbbt9tOjQPycl006wBMP4LbXgiZ8Z6hiwWrTkDmEfaO
	mglq+baF2Tb9VPitlE8+uhXmsHD7y1TQhmcopYDLhQi4NRnx+dKRAHuoEhC84qMnRpluQfNxNR+
	R56LTT3DMhLACWNq1wfO9mZW+Bkb4VMNjQWtQdY8WD5irV4VIhgZprXAl91pBrJJybfbp5S2Hmh
	+sXc+e3m9GyVGqwFkDQSRt/FPwxAyCWZGg+yP1LOUZVmILqamTAl7lClNuGEFifUax9tbCvBNiX
	ld428LbtKsALCCaj5Ya4Y1p09hZPXfBKsmHZ1cGse2MKi2vtWifnOCIGQh6O8lbL45FwtoWk0fJ
	IcZ77A2SAoOsNDHQ6
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd9e069893mr43926545e9.2.1797519584482;
        Thu, 17 Dec 2026 06:59:44 -0800 (PST)
Received: from emanueleg-nb (93-38-146-150.ip71.fastwebnet.it. [93.38.146.150])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm223075515e9.14.2026.12.17.06.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:59:44 -0800 (PST)
From: Emanuele Ghidoli <ghidoliemanuele@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Praveen Talari <praveen.talari@oss.qualcomm.com>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: [PATCH] serial: qcom-geni: allow the console on any serial alias
Date: Thu, 17 Dec 2026 15:59:20 +0100
Message-ID: <20261217145925.1129184-1-ghidoliemanuele@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>

The debug UART probes only when its alias is serial0, with any other
alias, probe fails with "Invalid line N".

Serial aliases are board specific: they follow the UART names on the board
connectors. On Toradex Aquila the family specification [1] defines UART_3
as the debug port of the main OS, so the board uses serial2 for it.

The console currently uses a single static port with line 0.
Allow the console on any serial alias by turning it into an array
indexed by the alias, so that serial2 becomes ttyMSM2. Boards using
serial0 keep ttyMSM0, and more than one debug UART can now probe.

All debug UARTs share a single struct console. When one of them is
added and the console is not registered, the serial core registers it
and calls the console setup for the line selected by console=, which
can belong to a debug UART that has already been removed. Its static
port keeps the old membase, so check the port type instead: the serial
core leaves it PORT_UNKNOWN until the port is added and sets it back
when the port is removed.

The array costs about 6 KiB with the default of 8 ports. Since the port
count now sizes an array, limit it to 1-256.

Link: https://docs.toradex.com/116801-aquila_family_specification.pdf [1]
Signed-off-by: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
---
 drivers/tty/serial/Kconfig            |  4 +++-
 drivers/tty/serial/qcom_geni_serial.c | 25 +++++++++++++++++--------
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/Kconfig b/drivers/tty/serial/Kconfig
index 3864cef711a6..1790c9672aad 100644
--- a/drivers/tty/serial/Kconfig
+++ b/drivers/tty/serial/Kconfig
@@ -931,10 +931,12 @@ config SERIAL_QCOM_GENI_CONSOLE
 config SERIAL_QCOM_GENI_UART_PORTS
 	int "Maximum number of GENI UART ports"
 	depends on SERIAL_QCOM_GENI
+	range 1 256
 	default "8"
 	help
 	  Set this to the maximum number of serial ports you want the driver
-	  to support.
+	  to support. The "serial" alias of the debug UART, used as console,
+	  must also be lower than this.
 
 config SERIAL_VT8500
 	bool "VIA VT8500 on-chip serial port support"
diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..9ea623385bb9 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -84,7 +84,11 @@
 #define UART_OVERSAMPLING		32
 #define STALE_TIMEOUT			16
 #define DEFAULT_BITS_PER_CHAR		10
+#ifdef CONFIG_SERIAL_QCOM_GENI_CONSOLE
+#define GENI_UART_CONS_PORTS		CONFIG_SERIAL_QCOM_GENI_UART_PORTS
+#else
 #define GENI_UART_CONS_PORTS		1
+#endif
 #define DEF_FIFO_DEPTH_WORDS		16
 #define DEF_TX_WM			2
 #define DEF_FIFO_WIDTH_BITS		32
@@ -176,12 +180,13 @@ static inline struct qcom_geni_serial_port *to_dev_port(struct uart_port *uport)
 	return container_of(uport, struct qcom_geni_serial_port, uport);
 }
 
-static struct qcom_geni_serial_port qcom_geni_console_port = {
-	.uport = {
-		.iotype = UPIO_MEM,
-		.ops = &qcom_geni_console_pops,
-		.flags = UPF_BOOT_AUTOCONF,
-		.line = 0,
+static struct qcom_geni_serial_port qcom_geni_console_ports[GENI_UART_CONS_PORTS] = {
+	[0 ... GENI_UART_CONS_PORTS - 1] = {
+		.uport = {
+			.iotype = UPIO_MEM,
+			.ops = &qcom_geni_console_pops,
+			.flags = UPF_BOOT_AUTOCONF,
+		},
 	},
 };
 
@@ -283,7 +288,7 @@ static struct qcom_geni_serial_port *get_port_from_line(int line, bool console,
 		if (line < 0 || line >= nr_ports)
 			return ERR_PTR(-ENXIO);
 
-		port = &qcom_geni_console_port;
+		port = &qcom_geni_console_ports[line];
 	} else {
 		int max_alias_num = of_alias_get_highest_id("serial");
 
@@ -1616,7 +1621,7 @@ static int qcom_geni_console_setup(struct console *co, char *options)
 
 	uport = &port->uport;
 
-	if (unlikely(!uport->membase))
+	if (unlikely(uport->type == PORT_UNKNOWN))
 		return -ENXIO;
 
 	ret = pm_runtime_resume_and_get(uport->dev);
@@ -1906,6 +1911,10 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 	if (uport->private_data)
 		return -ENODEV;
 
+	/* Console ports are indexed by their alias, unique in the DT */
+	if (data->console)
+		uport->line = line;
+
 	uport->dev = &pdev->dev;
 	port->dev_data = data;
 	port->se.dev = &pdev->dev;
-- 
2.53.0

