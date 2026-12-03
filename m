Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316840;
	b=kj7iAYi0HdvHNsIn7u5JMpF85eDZFRtqUEYEso8RThYUKeuxdMYL2Nf++RT2fCTEPL/S
	 WemnNxXDK6P2kNQau/8p/9JQ8XfLaarNCN6hwA7RSXLk7mCpLc529DYV6PegJ2GNnF9jy
	 Gw+4iR5s/sngTvI1+hmAT8wgYaWIlD4mFqPlPlUUStm5HkUO/WFEcCf2Y41uzI2Ffckoe
	 DB3hu52ZUN7TKMq8doy7wgOmYmUogaDCscoB5n9swB2SXse0ZZ2UtUXW7s1ohGqahjWcb
	 cL3dpWWpV8P9+sy2glhBxTxyGDa9HzY+oDn1n1z2VaCyNcXPTYaQZHhZKc1HQj+pNpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
	b=mUFFfe0yvRm7F2jjyt/gaYdWNvqDi2hyuHMo69ppYo/wHomThO7ODgC1rrOtgv0RnyNK
	 QHY1BRdVcQ2rSic2NTqO+zKitcWkP2VhRxXBZjWicGaS9jGzeCx/Jx2lgJ3J9t/vd8Hx8
	 FbNTbKwmWDttSxvqWVY66XBsYI0Tj9cCQuHsi2xiWs/1zMUtG38G/gW3jEORpRgdK2ohf
	 kCbQJbMpr9066Dg16Ob2fN1VdaX/RPz5B7+a2k/w8eGKtqiCBfBGfZ0FUvOTuVBWSMKJC
	 E2+Jm7+oTiacMRPEEo2ZZTPdMFtmI9pAxLhe0HYVGxUYWg3jlfi0cr/8t4VA9MvrE2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW018YrW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao6dCTIp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F6060A5BC0
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F6060A5BC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW018YrW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao6dCTIp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmRuo2433145
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=; b=MW018YrWk/4KeDFg
	e3XwwMB+2G+IYHN4rObAygKSxzOYO9JXK44JpHjBxKnyik7Q5RFkshCcTSc1JVdp
	wc5H4ZQb6uHNxhyQKjim3eS45CDBOAViqaJ+1Lvls3MBMlFPfaqeKUcJTl954XjD
	ox8v/nmvvdCNohdnNGTKnvSoN3WQwHtpLxB0cWgXk8CJTYFMFKFaPkK0jdg2rB0E
	RywRe+a6IbHNij2QiZrbHRP4ozPy8RPeF48C1rABkLxLqpO2/jgQ1XqfQpSvpO31
	ZXo0w3l1NJYcoec8G8jJ/4rpFtx4JIbkK8h1J3iCMc+/SejNBs1jrG+WipMc/Mz9
	zNq6PQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6duspp6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:58 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9907539aff7so9755912241.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316838; x=1796921638; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
        b=Ao6dCTIpsq+Ec2m20cjZ2EdWlUWTwnye9bSHwZDHkYZLbivRRNwFFemxyCik1+GaFT
         KS9rIt99Mokx9cQxXfD3hNnjnVN+XEUjRCm2sxlUgRpOYYCbKVor05zuryVycXuZDYwj
         7rKNhWR1eI8SYrjwESN2UGzqb08zWzh3c+AJYa97xFAUn0ayzUjfQyY5mhMzlGFnhMq5
         DQyFy+z+A+RuZwMeNdxS9RUqzQIrW9v8m+vbdMQIrtlKNqCkJ2B/Y4driwRcoaWe1t7/
         ipcw2DWPxsFiuyQjoN2jI/XuzWqTJ//eY55a1BBSRbQQWqpZHQa951s6rkTiGaYjyQeZ
         7/og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316838; x=1796921638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
        b=fiODZvcWduZvEoi09FYNhqn7XIgBSO0FBIuybP0Wpi1r7XXBv19OM430fT/LzXGk8G
         sOBkY1PBGQOqWx2G6Qaz8fHtfIXESWcGHAgw/kJhNgUF8SQRX0bayMViF0j7rL3cNp0f
         z1UKBSoeeAfFgXfydTT0imjuWBCI7fCmsEqlgHYLjYeQxR2I8es6ALS9JlHbHTsR7Aos
         EhWdoKp7EVScklT3qdrQE9BRuGT0JUfeNpz3mStS9b85rAj1cgKDyXqcsQdwmxslc86w
         neHaSrIzqF7K4tPhXpZ2LuPIKhh5t2C0+KxgQHA+BGoCtullLt5bSJA9Z4ZMXb6TH9Cj
         rJXQ==
X-Forwarded-Encrypted: i=1; AL+hErFLAKhdDCzmZXwWglDsYOD8W4MtpO3LSXGetAVjlDSjJ0IrPBbVem9Z3ympG9MKm3Qu6HkeVYjFEBHbOPIU@vger.kernel.org
X-Gm-Message-State: APuU4Z8QTZtyMpqNWFpdx52Ah4nomMGjU/HVj3tzrIiRVBAqlxiEnApb
	4/Hj0vp6uyWKCR0BVvtb8F4fp5h2jzKwVyo8Ebmf8pf0w1Z0oJNs5Mz0braeCYCNldMmTnYW5Mj
	TKUoC3XpPCx8gymlT/LGYngQiwnU0XFbSAoa54Zgu0iacUxWcE/28VKQmoFK4U875x/EiorvxZp
	UtVAE=
X-Gm-Gg: AZFdTZcn/nDwb7OVQ9FG7vP9AXXG6Q3FCCRcDNrMzUqt8jSGr/cymp7uQ0hYg5e4Kj8
	xVpsq104bDab+wetDnZUFMe1XNHXRrWy0RQpVSqaIR5y7o5r3aJ32rGY2t8v+hMnT6Y/UrKBEab
	SJc6hwTVe12EG47vgstJmdtJ5mwU5IB8WA4BRxc/AaaOsREMOW+GX/8z25XYV6toWnNYCSXbcI2
	jW6ZzI8Nuzc5uNKx5a9NDkdlCGc+zABjMTXXEF54lveqF2ZUQq6Wwtcef5RgcUgS6tXQAqvXjLS
	I/UGCz+b2974doAN6V5HfjTO0qlxnYCo3LQyV0tdMjWF1EWM9zkNZoC6uL/WyVnGtGggQTRl750
	99OlJqOJbh9Sdp3mZOKu5WXEzyEQw3VXmqLwG0OPKAx7LoeW1wNoLdynHUL0Mdf3nnw2xqwV6Oz
	DLfg/bq0MB7dZ7fY6jJUhu3a31t7CH+lxUVl387BuNuEZlcR5g1v0SS6pDLedZ8W5MPZItmGlVw
	CtSV3or+VHbrkIRW0xCF48JLOQj
X-Received: by 2002:a05:6102:548a:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7d7393ff5a1mr29743264137.12.1796316837995;
        Thu, 03 Dec 2026 08:53:57 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7d7393ff5a1mr29743244137.12.1796316837500;
        Thu, 03 Dec 2026 08:53:57 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:48 +0100
Subject: [PATCH v4 13/14] media: qcom: camss: vfe-680: Report the address
 of the current frame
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
Message-Id: <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: bDKndG0ttAwbtH_AYxR4DlJ1GePD7j-Z
X-Proofpoint-ORIG-GUID: bDKndG0ttAwbtH_AYxR4DlJ1GePD7j-Z
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b119ea6 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=qUNMMjP5CtFENEkIioAA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXxwbfL/D4mBgl
 2r6PpjK3JQXfG1O+XkijGamU5gHhHGo/R1Gti1ODihYGBrOLZMOG5asVZLu+wX2yzDEVISIH6LJ
 6XRln8/I+JN5Nm9wRDrEM62BpZl+grwSd+pHelOIA/448ssDvygd4Qz62tQfor78o4BkLNhZDgw
 QoNHFIOHADGX5iSNadFJJTGr8d5Mn+iY+SoDZYFXDWdsrjduo924jTo9EyDXKdN5T8vJgXVU1PX
 +xiU4QStbIW9LJnpKmREHkr3zhy8hzkrRrIBqjICpJpZ+tYyCvCEEoeNMu9uAFuknf07T5kA4ZY
 tqj1/QFEKfGG8ArPZZD3H6S+rwSfPVo3P80bsp6N6oKjWqe4ELMo80jy+iAv93hiRMFLpvwPV+Z
 acSPFX8CF0QVArZ2Kvb69jTL3THwYrqILGUHlXzVbXdxCx1ZaZ2ZmLFpbNfInCYRdSgPjD+RiBe
 yRogB/eb/67F7QitUCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX8wX1srsr4nTg
 FC6FO3Lo4sWKckldSbUpEP7PAbHVbFuq3QmCLtaI7OH9R7M/mmayWaDXp2TKgeSHs+yOwTpyFjQ
 /MEHjtJb7Y9AV8Drjx4zZgF1AMF8ypc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

VFE680 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

The block was described as a single register, with the wrong offset for
the lite variant, whose write client has one more register before it.
Nothing used it, replace it with an indexed form.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
@@ -54,7 +54,10 @@
 #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
 #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
 #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
-#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
+/* The lite write client block has one more register before this one */
+#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
+						 (k) * 4 + (c) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME	3
 
 /*
  * TODO: differentiate the port id based on requested type of RDI, BHIST etc
@@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
 	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+
+	return readl_relaxed(vfe->base +
+			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
+}
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

