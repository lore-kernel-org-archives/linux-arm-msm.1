Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126749;
	b=Z/DdxO/xH97G5FwZcDR/VS1i2gL8qIrITY28QDn6+EEgJ7bcroIXia9NAu+ntZB/agqP
	 DFiplxvfT+sOIDrr1sIif2c3t/uY5EEhYf8Wvp9Jao5pcT32pqnc8W4HoFqAi8M6AmWC5
	 BoZMtGRRuW6ZjaE640pYmI1VOFUN5oZ378MyZSSo6tBF0+TnD+qB/sTUJIB00KsvrDMMW
	 pBRrnrSR+QOHYseIQvvaGXlUrfOrSjzHHMdB8fvdjWXqus4melOE3Npmy50pehA3rOmMw
	 PW0m35j25mj1hiUX8a49pTUzwnWTOIMb/2wIMCrBqMlfgt1KKfNtDC3GYdr6rpjpaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
	b=FNIZgxVV57IvBcsOYI4gEqwzCxcGLttj00PgjdmbDUPCgpxpK5j1IxS7fTGiriNY6lMD
	 /ghqItKZSOVkXG3bJM1wHVR/3OobHrSzWfom6gPEu0JDkQoeXIdTij9rwQ8TKcUHwF5o2
	 Q20pWWwncJUyidovxkxUVHBKYS28BsxfF/iI0yImI2mvAZTdEr4vZy2mNvXQRtp7Ex4YX
	 3tpsiy/zlRYiWh2gqyZSm+l+iairVDJ/MZPkgtbnRaWUmlQClZNRaUfY9v1K4FH+EKHn3
	 nRMzqwxkjeOlq+J3J6HmELw7Fc4+JctMn+J/rx/io0HWkrtjmnOqMKxN15wqvkzVwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZj7bUoU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2iRgUMB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C173606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C173606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oZj7bUoU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U2iRgUMB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIxfcV1707459
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m9IXJJ979Vckhl2QGiAQnJ
	1I6oymeW5eCRtttuk4t/I=; b=oZj7bUoUCQKCjM3cGb5HDFAdx2HkcbSl4yJr6x
	0UUzdCIvN+VIhjA9U6Pdv1nqzBqibYI8W3Nyv0OXO6aj+IfQVu33FCrM5Hnsx+l4
	TO1zLfQ5E1K/pqWmZIBfuqK0CmmuEL2QLXyhscXHwKiQ9uMb53CPww0xf0rDqSn7
	EjkQ1J9di6+ctFZvKvPcRypqhZEgCogS8/IdoRYlksS9507CLpp69t/oxCFMBC5d
	FUSycNRVerICrCfnlJ/w8EhXMb+E4PkECc0sGDYI7CF7y3UVkRg1/ef6mruoTTIQ
	hK/pQuY8OyRHU+NdYsePUuIC0owejoWbzP/LdTKyjWoqToRA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61stv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 01:52:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so299376185a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126747; x=1797731547; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
        b=U2iRgUMBu+jqf87NMNLodkV5kJ5QS/nrDOOFBmUuRiAA0Al5PUUjRjyNOVODZ4Iu6k
         yZNpT/WLDZ4nPaaPHJ/Zmu9uPNHbW8f8hH/VtzIvrntniYrP34qkOGgUmXrT4ojL3jSo
         oRgEzHw+rWj2CwPy1HttK6PP7s1sPGhccbM32OCW1hpTgIi0pd6R5dje6ZUd2XTAMbP9
         iQGR1k6NQrXH5QW3SXQ+gxFWbiGtLd+b4bdGM9a466dcQOC413lRTSHAIrJhh019CwU/
         cqKCz8CON70cjktDFBiCg/o7KX2b5AIIUGR362VuCLgpk/qzvq0FCoADsllMk5o2voeT
         5Lbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126747; x=1797731547;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m9IXJJ979Vckhl2QGiAQnJ1I6oymeW5eCRtttuk4t/I=;
        b=fb4VqDO+4aK9M+O0q1anxbhiVcrg19FBnrZbqHME6E+ev5LHNgMvr0VWjpBUTwyrI0
         F03AjUPhjxZizWKOgjThHxEs9rPfmIVgMFelEt4VPUwfYmXxSz9ggEWYuOrVqijVYEkv
         Pog12qTDJNVF5UV9gs9X7QU9M2AA0RiOAmKOMOBLZT6ZQa8CmCSSx0Y9lK3azqnotNhR
         2fkVKSM2j2iPCNNp2OhEcDan28vlKM//WCTGX+Yd6pNG/b+VVX8ba0ERXeuBWFTtXZeO
         VdVjiJcEeem9588s/AfxjL++xgtd0KytOLb6ee2qZH3D2Dra1HlCg+qcXfmO/KFf1UU1
         cTgg==
X-Gm-Message-State: APuU4Z+XD8gRIg+L2Xu6NbFCcRhRKRU4zOT39ExQFphUM0SBKSvPjkeG
	z2uIln0gDKQR+R3adFE9mpWZ9JxseZhPQ+5zjYRTM9C+c6M+t4u2GN33aYfAe+Wquqr67X2tyR2
	C+PmoSH4L5Pb9w9zTFgs4YKG+7Xu2dlFwJBIjZ6Cxnx+aHpaxaeiFvnlqxh/+rIxjCkTe
X-Gm-Gg: AZFdTZfhO9f6o6y3AEOLV8tqp6RRpYiBDKMOBswvfYko6POJACOnYZtxwIeUkzz23av
	kM1uU/9Ays+hyKdGDb2NIVx07wDJeNC2rdpHwfPeAGVs0ZBC4R2i7/pdfUxkPOSpABl3xX5cwJd
	tG/bQaHW+vKLWjzEwl3VqeBIf1/qo5eoVRnmYC8G5xhU7nRhQOq1AYP9izLIZUnYVP+Yq6ga6GH
	VZZqu3RCjSPAPdMCp+lHG3r8uf7Rwwdys0/m+GsKqbSikVezI8s8iG+Kh68FFwHNBdqyemAiw7C
	sO/ACQqEwn7aW8UMYQUraiG2p8k67isfC9DPrwY46yXxNzZ/BJetOX1/oMsIwZYXZFRbnugJjw1
	cu48ny41ztSc7GA83CDSUXoKpDOSYrDoRjZejihOnMikVWqvAqdWM1SokFys/ALsTgtwu2jtuq3
	+lTE716Hd3ZKIUBKpIjacKnEN7ssicPcrl5bPlX3FOylLfEHFFo6HsoHJP8xn+Lw==
X-Received: by 2002:a05:620a:4015:b0:949:75de:b22b with SMTP id af79cd13be357-94b00219364mr416724785a.2.1797126746987;
        Sat, 12 Dec 2026 17:52:26 -0800 (PST)
X-Received: by 2002:a05:620a:4015:b0:949:75de:b22b with SMTP id af79cd13be357-94b00219364mr416722185a.2.1797126746468;
        Sat, 12 Dec 2026 17:52:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] serial/pinctrl: qcom: Fix UART RX pin being stolen by
 the wakeup IRQ
Date: Sun, 13 Dec 2026 03:51:36 +0200
Message-Id: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACj6HWsC/yXMQQ5AMBCF4avIrE2iQ6RcRSzaGowF0iIScXfF8
 nvJ+y8I7IUD1MkFng8JsswRKk3AjWYeGKWLBsqoVKRy9JbQbtjLibrQVWlcT5nOIR5Wz3H+Yk3
 7O+x2Yre9BbjvB4UydBJuAAAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1222;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HUjymEzrqKychO/LmejwV5P1wLNSqhZCgz7dDaWVl1Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfosrw4ZB4uhNdO2wvuaQx6dCgXm5jpY/8uB6
 DjItlMtjLeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36LAAKCRCLPIo+Aiko
 1dP+B/9CgU6qwAT2n/fhcdZKkzIRPSbUVIXkhA3QrQG7bxq/1tYG8z07c6zYo17a2PjqVKrURm3
 WyBb4NCLxhB8BqBVHv41HSmbaKLrPB9aI6j32DbglhnNUfgZdCenzO6h+RXRHFpq00sXcLsBAMt
 2OiKzHmV0034wa52/Nl7x9Lwesl5DzcX951GVtQ1sP5bHHrASb2v2TLMftiTHMrzWDvwlnf7N0B
 TfA6ssMon2SJzDh9gL/60Eo5DccfeEnB/9y4OPox0+MI80HXNgOCFiLpJvQE3124iwZ2Y42HcyL
 kDXLCzgiY+RytVvWgYcFB5OY+w3Gc/XkVmR+ISZXnXTVtl4m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXxYd2da12gDRw
 qjWRjuPq6JtYgsBOSIPQ8/u5iaZEdqqqkwOmCoGG5rd6VnWalTcKdoiomGCDNIBTekiySJcLbzB
 mlwxoGiPf3SOCsprzw6gyZ18rjxqQuCFLSRUex8jr3ox5KEhcABfN88nu+oOXLM6KjKoAE+fTM1
 CMM74sByPrM19ZhGTVYpvoeOtboseiIQMle/M/oIw21hZHyVv3mScFtK/onlBFBOoPQpKhItiH+
 /CcsBxq3wmg2nNZxJENlG+omjcvQZDkC6NRZPGLWtCqMTHRBAR3AQFaja2dRrBbmsmELwJeZ3En
 FIiPxWjYKlVjf4vJ6AOIfRMmmu1Yk0Oj76OZsX1Xn47cvRGr8LrgC/cFzjYqnHOHffpeJ/pqlGM
 zTEJGe+WC8qlKdeSxhB/P/jZFZpALN5+pg0aOzPztcokt/BjJtXrhotxBgkAmgUEzOKo9jF0LrI
 szKAXl09PiMbXJqvMhQ==
X-Proofpoint-GUID: ErkqgPNoWVWiDrGzUAOX2nQy_Pd2diY2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX/0FbhDhjDTrB
 fouZhV+v7DS6gMAb9ih5O9PfKvnDuI4KKBVf1MGjsc73jFzMe35pPstQ68PVgdLF+5w6ZD7/YTZ
 TSdAhAuxSy0Hm6DS2QU63oxq2Brs+Hg=
X-Proofpoint-ORIG-GUID: ErkqgPNoWVWiDrGzUAOX2nQy_Pd2diY2
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dfa5b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=oJJjOzibLPhiTIw9Vs8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin

 drivers/pinctrl/qcom/pinctrl-msm.c    | 19 +++++++++++++++++++
 drivers/tty/serial/qcom_geni_serial.c |  6 ++++++
 2 files changed, 25 insertions(+)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

