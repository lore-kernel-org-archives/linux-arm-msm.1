Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330323;
	b=giRnnjFrsCZ7PEyZYu1Ig0QgQkT/KNrP3U3Rj/wIVjesV/MwixgYu4uOD5fLRZvD/6eM
	 w6MkGdp4ZxAi0RmJHPsCjSzJPsg99ufUtlWlNZnWSvG6HY63dvOUW2DK3UPc6CSVLTWcj
	 ZRzwKMxBbIR9tWTcB3jUyL5sy2NOGlAojsBfTfcGNiLVyV8uDpcZb5/m61W6G2jLJc8Ot
	 X7YMGFVte0K7aDJp6q5QsRebGMPdZyB522PVAKcH0MlAdJr+8xfCuZTkVJVx2L9urDyGQ
	 VrzGQVlie+jWPBRBsTZ+wS9rBVrDXOV54VNYWAUNCbffHfAdI8SLNEQy11UI1dP6Gnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
	b=OLd58gCoC6+cXJ8NR41ksLD5Z5szM6KQieeBipem+u4xyWwvEEKevm8uZdg9XUmqFI2D
	 E1uPmy7vEFhROawu+0hqPdXO4L94Czuq+J4pwXoeYnZYnFvwE3Dh53ilHhn7Kr0WeX3F5
	 B54JmtGqryT/601b30pK6mV2U8iKytLcJ53zbi3hdrCH6OQRyUcrwL98I+96iYV3Fr408
	 Ikf+mcVsQGtRlovk3FoXAYu+vk4/frBwUq1XJ+oTjG2Htg7Zm8dxzB7uAzoqtPPWE+m2D
	 GKhrT2bu573vU1qPoPYegftYKZMb5rM4lfRCsn5c0hDgBmr1phnuVUhooiZFgd77n1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvHlvfk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeWZb1+y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F07F3606A338
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F07F3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvHlvfk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IeWZb1+y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kTCR4125708
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=; b=pYvHlvfkTxcE4alZ
	2j7s49E0Wc05WUaTQElYd5DWA2DPHxe2MjFwG1dl3aAI/PCQUzVJL7z54Kr/NxoX
	R1wQVP4+1LFAa6tbOkRf0UAjBoVxekd9BJWl5aUkXQoAbgUuBFMuRxuke8bS6UOD
	+VHSAJSzbP9F16V2T0TCVG3SHWZVNncypi2UGl/VxF/QQi71fx0PK7vkIxEjIDwC
	C0qWox8QwAEPi79WewZMzk8u3/uYWdKe0bCcciKvgY0AaQyDi7MGgdJBSKknIshz
	CP1m4XNzSCpUHnIKCGFaEHeAbeefhu5fq2pzMNfl74eXDvm8O7UBF0MabCX/lQRg
	FJBrWQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf26y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso7877271cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330321; x=1797935121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
        b=IeWZb1+yymw/agzBNEY/1Av6yZvnoxWMZ/+kAQRrTS+E51WbHsCTNnZXkPDRnzXqxd
         0gYamogILi98F6LD+6dbCpyztsNo8K7CsNcj4fFarbWcZSsjsJ7kMS+m+38Lubrine+7
         MCz1oQrVJyhEglfFpU3acy3PiXf15DTbcPwG0r1sBSIICqUY4qheDoeEe6B0phsLvND/
         1xOOZ2wjzvFS5YU1nSlVaAA/IhzPeQAi9lR954HGfPkrkzUhzOh0HcgmTCmbt042l27g
         A7em5PAVQDWBMg1XjfIlv2ITY0vgbbPz9eJOhyfDnwXEKP9UqhxLigAopgDgCSWhFeCs
         jphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330321; x=1797935121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h6RZuK5wfNQnjqvLU71l/tYJC1/IvRlyz2ZIP5O5VkQ=;
        b=IR8Xt4nQJSXn7ZPVd2b8Da+MuRmFIrci8hOkmXpkSh9Rce/4T5D+77mIF+jKbGf3HM
         /BCuIA0XipEH+KTvay9kVQGd2qLcQX39/z0DgSk7ABHpBP5doxvvo6hVvbNAP2yLjAwG
         X8YEgvPyfe+Vo/Uw5I1ZFTnsEgrUrqLZdcR9QlvVXhOC5xxLL73F5SzFpZyMEOh928x7
         /IWSOcrJ34aJfJ0wSaajbEDxOtykzyUfCs5TSJ/PJzSvYjiZO51xPlCr2lLpoWN1Ocr3
         zJb2pfMqZAbNS0TzbP6xSyTjtz4aIKXnnxYmjCgp1+IRtWt1aTBOyX/M5ttvhhefzlNs
         y8lw==
X-Forwarded-Encrypted: i=1; AL+hErGJpUSNGOngQXjGbOJs49xjRK9Ds/7s7YimpTR/sr7Cvk3okMV7mBi/WHAqgjqKs2wyWcuOP+izL+5avfX8@vger.kernel.org
X-Gm-Message-State: AB4q+uHgoDYcwYXfjlyCD9OhY9qRrqBQloJyFIcxfA9lEEqnq1u1JFna
	RqEYzeMVXpqJYEDHYoT6PWFpWe8sVH7odM09JvbVu+gW1joLj+5DT8eju3wemVfXhkUhHrIXaWb
	Uig1Un82FEb48yxMUZVQAcmwqG4Ow4P0hvPWG/ULs9o1615h4CbzpnwgM7dVR+tAEEIoi
X-Gm-Gg: AZFdTZe8xbWS3k8dJgKfdh45AO4iBcVz2ypYJFecs4I5uO2ZgqqRYhStuIp8cs8XMfa
	mg9iH/S5LQkSItaW+gjJL8u2Nr4Lw8IzO/KCjfa1Qkz1FMV6TbP5uOZTs6VF8MbNX3mJL/L/oe7
	7hnkt7yUyDu2UR3lxYf2vt28c0OXXaQfkgTbTxTflovA3A8nGNaysoBTp+0TpI2MBB1Ievznvg4
	KYLtxZ84yLagWskkOriXOEtF3v00AN0yc4zeoPuind4zQ8dbKhcPBMjJwI0JpF3XOjVNMgX2ZDV
	LxFIgQ9dnTNmsa9+XXmKEvoW+AXYd+0sc/XecYBmN+igo8IXZ3b5cciSVxyv1Tn5qJ+DdjACv9j
	ipwBr8h1fWuYM2pkPuymfnLHU1Ku4xek+Ss3WyCvj16uTH9+Y1wbDI7Qebky6LNegGWOCGDWnaG
	3rJKahIfdfqU8OeK73R7y5hjKVxdZ64GSSSYe6f8Aj6/nDMt5oKA1L7MwiOO2nbCvP5R/LaIru2
	ZXGt1NygaQOrRNRWG+ymTovjSjYTdRVtOTF5JA=
X-Received: by 2002:ac8:5fcb:0:b0:560:495:1dda with SMTP id d75a77b69052e-5603002e679mr26596381cf.21.1797330321188;
        Tue, 15 Dec 2026 02:25:21 -0800 (PST)
X-Received: by 2002:ac8:5fcb:0:b0:560:495:1dda with SMTP id d75a77b69052e-5603002e679mr26596111cf.21.1797330320519;
        Tue, 15 Dec 2026 02:25:20 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:03 +0100
Subject: [PATCH v5 12/15] media: qcom: camss: vfe-680: Report the address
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
Message-Id: <20261215-camss-hw-ts-v5-12-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b211592 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=qUNMMjP5CtFENEkIioAA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: q_JvlPq2ERAwYC4iEUkzzpwkiBw_YI6e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX9GncktHnifZx
 +YUO7G+/z3jlZUb21WWnhYORy273A8ygofJLL/Y8lFUgQGJ3ydUXHlSQu5+s8i7ir4gUNrWFI/7
 CbSTQ7hW64jboNGwDgelvgtPUbksI8f2Eppv2oDz3SBVA0dp9F+Yu44OzikJke+7ZjG6E542D6H
 waGfeDnCSCG7NTrPN4+L1VI+Bpcb6LyGAaDZbDSGO5UkDkvit6iYh5SCpmICcGYQO4p6/jCA3ii
 jfxAK54o35pvl0X30abzQMexohdnRkfKOqVGFUPiQASQp6NDhHs5Y/GlIwVWCHoeKuNs8vsk/5V
 JOHIsjN56ll7WJEw7nauJUvDXVrtu/cYDQhISyACK1VOpjM3YlRl3BjzEHqWvXibFBcrrcUsKuc
 nzojxoYAWNVZd5FdYj5eaA6TsrLblwBCP2Wz9wKUMgRdB0PGX5GiLbZ+AXrzKNSveIcHHElbilS
 KxhxQ3z/tAphQmP2QBA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX03dHbz7KIfsC
 0UzNfknnaaOWlbRYYKMCAmCBnlkYG1Ea6cFVpBjJs05FaewkvsWnw43W6G0f5DK2L8MG+fwrQPY
 WspEnNGQhy+WemGD7QE+JbS/zX0TjSc=
X-Proofpoint-ORIG-GUID: q_JvlPq2ERAwYC4iEUkzzpwkiBw_YI6e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

VFE680 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

The block was described as a single register, with the wrong offset for
the lite variant, whose write client has one more register before it.
Nothing used it, replace it with an indexed form.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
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

