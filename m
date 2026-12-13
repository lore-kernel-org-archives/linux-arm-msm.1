Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126753;
	b=zpqgzTCa63chQFdcSOwWqAyzaCaomvd71JCtSgaPIUek4EC3svxK8KmJ5v2c3zKf0yLM
	 DmazkEoEJOl0+9J5UkdG68QE7JdAOvRqBXXFQ0XtK5RQQw/fDuXdMrWyRQ5oejSNXsNOm
	 SaNiikRcnXeyw0/0ks5ysZrxRN/z9eVJ3pHKyl8cSHojZcaXWXyw0bs1NbvGH/CwKIvjf
	 QgHtMeSkd9UGZY9Bmn6Z8SXDrKQ1nYbxxyHgeZlFdG4l6BbTFIaEVimm0DkawaPlY7kP0
	 ijc5rCIBB6J9Sj4SwriBKbggREI5krUiBHb9BG1hjg/+pAEPKkltpEFM1EAyGqGO5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=e+GwilxVpvsE7srDdsoMjgRkuisjFM0YwaUSUKVxAPXP3Rl9fvLdFB4lZH3qK9NO24DS
	 ztkgomB1fOAY0uGMQHfaKpii/f2k/A5K83tnfoWd5nJd8o3RV9IkVxas5ZyDGNquqvRkx
	 UiOezrCIV8gpPJ2UfNl+LL2Ci+qGMrfnXLIGgvmu1lmXnfSmS07QrEPKCk5ojG5HxZ0XM
	 +mhvZQDxTRQ2y6tVN6dSZeeDqYdZSgsKo5cegSkEmlBx+eXsOuVFnIDAumqLZzYVZb2ty
	 Viu43yfIYOgKbLucTQyk/a7XC0dIBquNJCUEhiufEJqpZvHvsA1E+OQrl+ePdmC0Y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A99B606A680
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A99B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaNxm3693314
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=Qz6CwIOI+1J7C3WJ
	o27hxpAXDQ1B/YBBoSsSHof2gXbgRdIdytjbSPvbeIKJh+qr5RW1ea5LsRG+OilQ
	+Dg5j5Pup2wr/YcAyYu31i+izSg7G1qeQz7/16wJk23SbuD9c2A13emuPh/YaunV
	xUh4cbiplaLetZ+/Od3WT28uW5ks7+wUqGpS8ZQpr9E6zd6EZeZ7AvCyWnxoV/Z0
	fe1ldvcDYU0IA6bu8S1XFY1wUI+HlENnsoFpM2s+zYPSbisshftetXfw487WMq26
	k5AwK6YhWw4yCsE0wJGuUP1n50exeBI49wPD1oi2y0hOqwHkbv6GC+g6rEYCyNIZ
	EB4jdw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9v1n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:30 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923c287b30eso43042496d6.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126750; x=1797731550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=fLszBnUPVD8dI4GiLcj/xoi1pGdnjMmQKr8G+xWa/C0qpjRWr2TNJ1WrLN9QqvORKD
         uj162xzvD0k39vdT5kyQ3zeH3OVkhu1G1+kwyYvZBLuhERdKeO4jreWrKBCw4PBAQu3I
         Kwjn0ULzPiD/eZKI4bajZGAQ/pYnUUBPG8dmcg5yzJY3El2IdDs8cFu2JPDBO6NFdIOU
         wP8yohTQv4qhBL8AGdM0BWk3hdQJVC1387r2a3ijwRhzb9cKfnIQO4ofilXZqdYxDHq9
         cLC3SUguTs/K0HqfAYYTsyJ5r7yEZs3hrlNldrDlghnl4eydvyP8vejNGIeb16WqAdna
         pFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126750; x=1797731550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=L85DQ4rtONobgwuyp44n6Sk/P2ZzQHGcDmBkf0VrfwXaay+FGla3G6OG/SIA6g2A2J
         r98DerMRTPwmLbwXozfAl284a84gxsIT8C0fbGXiisawk2hWQTOtq8Q5ihdov0Kw0atV
         6xthLYSNhe2NYqKkbScCCJNgWRLo5TlYxWPuUjyA9r/zXabrlOTSYstO5DfKz6fARIFC
         mCNhEpId5t1pgTPg9dOpNPMVfqD6FnzerupzJ7daTGADa4l4HBXuYD69OSrgNxkHdofa
         TwFd0MlWPcHPLGkgYIaBd17Phn3uHfiyP526auzThi2YghjNK4S72u6xQ3TsrSnRX6kA
         vJ0g==
X-Gm-Message-State: APuU4Z+cRichAsf17obW3+4Z9z0J+yhTmEvNX0WBNKny9NgmyuHoPFBH
	KbnVLZMbucX4e6zSYlPZIkwLwfnBjuf0Ve0TxIZeYWQ0tG+o0I4IMFgX4c2WdAvDONasj2K9bFc
	mEIj4j6Jkc65EzTtgyjezaJNAQZ+YSWAjsIhwNYX7RRYNLvobD5nG0v+jKp2QlHsb0w5L
X-Gm-Gg: AZFdTZeeKVepUUYud8I2qdb86PGgazluqVJ3V3qbSnu9mXaFZBknklq08fNjDLD0F1/
	TOeFRS4bITDauh6Byua/d5vGU8CRbSV4RT7DOqvEaSrcNhl/GgKsWhVlzPsKIcGnMkRAPuJEdyS
	kb0auBG1zq+bYCWH/LFoV9j0FwzFt8laFs+Kuc9sG/EKf2zSIeBjCjUoJfUgAodcEO/9UYW9eHg
	x5KHYgV2ZH5iEI49F3uAKfRPWe3cM2IxpqawMr/MS3f8lu0x3LTtW4QZP5WdSXhoHuOTuOFm7nn
	ISbqM5frp913pKpZ6D1iGcEBD2jH8SpJ7IkSdzx9pFfauP4XKr/UpsM9dnoT/cCNtpYMaaZuHeH
	Doo+5bl4vgOA0FGBOF3L77TJ/u9zOfjKTyPCHWxcR8Z0QCLEYw4L2JWzSHJkFcJP1XD5uU+Gp+U
	ZOWTI8ZBtlpjtWFwa3tavAyLDk4GrDgsAEIbVgFhU5cBFtsEpozPoRXZMAT87xBw==
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101631cf.12.1797126750162;
        Sat, 12 Dec 2026 17:52:30 -0800 (PST)
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101481cf.12.1797126749676;
        Sat, 12 Dec 2026 17:52:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:37 +0200
Subject: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpVsZtgtwifObgOr8843Ry6mM8OSUWfhgf5t
 3Lrx7iC3s2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VQAKCRCLPIo+Aiko
 1QCeB/9nVie1Nmr7SEp8St1jqM/oE9U8IUj9FBWsvTo+qgA1g2w2ps0Ot8abhCJsJ9N7vEPOmg3
 vwiftNdhBImcL9nOHc3X25rKvoKKtxo4R38qoL7NJKmkP/f1+kd8i+1ZB1OqVYgZSD2ZB2yTAo5
 68gW5VtbgdMmaVUbEqmB9omqYKmmxPu1/xYeIQgyIO0K+8ov1g34sDHqvrFXTOYqR0CHlZaoHPL
 xGJHooyDhSJuxGL4j4xPHh3u8Z2us21v2u+HKtf+z8+Qb+4bEgcKbS+CkNdh03xm6+enuNU5Ugm
 Kk5OZ10LXfTYiTaykAGS18JFWiaPqXzQk7bPeoDfEb/eIq/Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dfa5e cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX7nPBcm7C7rSO
 mkz5P8PXGI5nhkwONe5PyBEubomRY7HFF8gHm5Ykz8xy0NlDnEcHmi/JOuPdz0rRy+EvERqMLmx
 Ua/WdeslV+RkVkbCxaHsfTwca2uWrRFdA/Kn4R8E3vS8OEmQ8DqPGBrTxaY9U3m8InozbrJ/6wU
 EiXJMPgjqEzZGi5S/hFmMlitoxMV557gl4tMAsGvH9D2dDR4xzHyQbKBiD1J/YPuSiwzm4ancR3
 N9IT6hp0k47PmDw97/2k4VWS8IHjWZpvrBeu2OE0wXEuvAEav8wTeUqerO5VJfx9mp2N2Gv3bd3
 7IRrUVgDDN879kasosDAKnnTf+0LvrFopLQUr1aisxv0J5NYr6epcwZN7mvsMYGRfmcvdmqtDzs
 qBM6QDDmUAhAUIIv1zUyFS2UqRfwKOU4kvl7qbNO29x+7F887nbxB949T7NHFAveX9E5OGWCiWI
 mtL471gQq9hiHne5dCA==
X-Proofpoint-ORIG-GUID: LgWe7Ocqz08rFK4Btp3GAUD1QacwtM3B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX0bjucrr7S2FO
 T4OIixStVYP7wPTnO3IqNqYWUV680KAOMyFb5+aUqlkx2tRmWDMK8PKy1hwTflMpCAynZ4xHyL3
 wCigFVT4TIOMycpZq1PjFPtgTFZzq4o=
X-Proofpoint-GUID: LgWe7Ocqz08rFK4Btp3GAUD1QacwtM3B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:

  Bluetooth: hci0: command 0xfc00 tx timeout
  Bluetooth: hci0: Reading QCA version information failed (-110)

Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.

Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
considers the default state to be selected. Selecting it again on runtime
resume is a no-op, so the UART doesn't receive anything until the port
goes through a runtime suspend.

Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
platform") depended on uart_add_one_port() suspending the port before
registering the serdev device. This is no longer the case, as probe now
holds a runtime PM reference across that call.

Select the sleep state, which has RX muxed to GPIO, before requesting the
IRQ. The following runtime resume then switches the pins to the default
state.

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..35cf65c240de 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1995,6 +1996,11 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 		goto error;
 
 	if (port->wakeup_irq > 0) {
+		/* The wakeup IRQ requires RX to be muxed to GPIO */
+		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
+		if (ret)
+			goto error;
+
 		device_init_wakeup(&pdev->dev, true);
 		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
 						port->wakeup_irq);

-- 
2.47.3

