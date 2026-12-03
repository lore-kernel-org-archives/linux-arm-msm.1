Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316841;
	b=kLihvkk5NE/wXiyWf6699Q2/opdmmiXT/p6AGKfCPoTYtuKq7M9lQQ7yU3X6+2FZ1mgS
	 5iDHhrjlGLmS716YlcQVk3zCNOKJpKIOfsyippTjuekYzGtRqfyfQmtKqONGg2/hmu2LU
	 ZLfNi3qnOBwa4ncfMiWQ7JvSXEK+VmKtsbonR3PnJYHqHGYRSa05suYUd683aab09OhNv
	 Gl/vANNzU9dO6F3NX+mxoeVIbL2toilBMk1Gnt6TImY3VOVOlFnUS8yegOfqs6iN4FcAY
	 KMaE9T4VAUOsgoNqGphHuS/m9iPNO9wB0m9AmKBn3jRxqdIT27zWV96Q7vIwkziX9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
	b=wk6o2lc6f6XMbwP/Pumql4i2jxDJops8JgoKMCnfeV7QJswo4HOeigDK8nLMIXQMvudL
	 sqygHT+R/RPPTEbAal0l8OSbeh4ojsYrjWn9ZUFMcT++Ub9XAeTWG1xn2GHnDOll+zrKY
	 DHSlQ2i/itZbDwnlUzUFnf1zoHlUI+VZClRujkof7SLE/fG3O6kWw8f2+qlV4dwvSCE+X
	 JGp3Jp2u07pmKATOv0IWoMur2Bm9clb1dKXhWevjvXhvIxlVMf/bL6siRv3fh0PAkhip2
	 YY+1XgxH5hvADovFc9oM74Va/BIfVt2Nml+MuY5g/F8UG7cql4IPrUVyR3CcxOZIuLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwKJcud2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5QLin9l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC0860A5BD4
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC0860A5BD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwKJcud2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5QLin9l
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmSuh264436
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=; b=MwKJcud2kuLjoZGE
	sFxzG9WEhlDtzW7yLXrWpoTahIf2tFNaFvST/QM6hLfYhk4zD/s33pmSgzDIm7Ab
	n0hb8RreGoIbcyF1RWj+WkwEIsWyh4UmoSWvKM9awdrYy0gTlkj8tc/hgQ0DX/Bn
	fgG7FoBJg76dzWMa05UYh3gB69/GOKOFYl1HaSJhyxocBkM+QooUHK9EoL9nMz+z
	Z67OYZ/C9KA3w3Kkp5ipHfvej+IzaJIWJEU90Tm2Yz8aVvmfEnxnv8A0SwhzsRW7
	HaOAdStis5nDoE/1BZ33OKl+WPxcDGDMpZAs14RK9Ny3FZNcoVuXiq6G3JQNu7+b
	SW5QcQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5sx6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:59 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92125ff2d08so210796d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316839; x=1796921639; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
        b=Z5QLin9lo2twz5DFojNQbVszd9ORTFA2Glg5eTssY3Kf92OmkqN8/yK0vMUR1KsOCH
         CZqOvxwmu3CfEDGcBAOHwYo617fftrSKeqKDM0qX9GSFsBbJcpBECCGPQhOkKzQxIFm/
         VuSgJU1gz7m6wZW9rItSMx2wkWSLCg5lfaphTMrbeGcSKrlbgaXP07bJO9oGRC0lYdhm
         0CGwaeIideYPziU51nyDwyAJxwNLl+uAfeqUOuo1YYej1ByJcS+ogARoXNH5WZA90E7p
         HmnSVe+9dWzQ4UOH7Xh5DMm1bpEzZU6uYTwSK/gZedemG7n2O/kP9w5nl04UdOCBZdvn
         4UgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316839; x=1796921639;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
        b=x6uV6Ydsdc8o8liHycsS6k+h0PfWq4qwnKwbliYadDZ6jMhlpBYCI5KM4NVfXzV/wr
         KWAxu9P6zKLweGEoPtdjBMaxgX+krY6tsySfIarSC3zGp6NCKyDHgDeWaY1Dljh5Y4tM
         36p9JY+InLKTrHXf8L34mkDOUkcQR15920z2HfnCOMhuWMPGrhb13QUKvbDAP9urGCp4
         NUQOXoWeJoq+qmSZzF5WkC32+2QwE+vfuWTXAndlK6XcrH1N5u6ip5nZ23jCrCNmHi1u
         gtKvIUMEijtHlnwZLQcJ9ovYu5qXnAjPLkAT3F6zCpXsIFEeBVIC3RS7zsYwJuc2ooIG
         wXYQ==
X-Forwarded-Encrypted: i=1; AL+hErE9KXZ0h7DPfeFhzQ5wbbNp4gwsZ3By6Aa7aERENosR2bkJIQH/wJQwnSNkVneeLuj5buM1E8QubCfcWYxJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/2yxYCTLPxVKj89OFNpgb7ALbmm+ljfKUhNGmvE0lpjS6r9y1G
	Fbn8Ia7lzE5aXXGqoiucgzMEjGVW+mYI37NyNFXHSXRKrLC0kYk+oz3Rkm0MepIRu1TCHEG8QK0
	5Rf2jbWkXvmmhxyeTHebThLgBEqkqet2rW4PYyhjmHzmTuMKKMDtlaqd8lPGP2tdg8lGrSycYym
	SvY18=
X-Gm-Gg: AZFdTZdYbBfFi9N6T0QK2URxF36iHR/X79o2mFwU58zyDmhHHVTExL2jj+hyWUW79K4
	lQNusBZLFb3rDQ+CkItSmB0MBCuGPVT0VxJ9mzyrd1sWL74YVMbHJDsyns/Q2fxHOqQHu9HobAG
	pAbOSGQykpf9uUUA7kwJMceSzc7Uh+9rsQcs9yxZxlkHgTCda2FxocLk0U5wKWnx/qCwMqKZi+c
	Un1U6cao99k4Agi+SZoVx0SHholgZF9pfEIE5RMRjT0BX4wz8LDoe+hvyhSYHb9CvR8BBF4Trt4
	sk5IdaKVm1JOKPq77MfdMdzLrvqb1QXG0T/R3xpTklqQJFa12mkh7Oo3ZYngar0qVUT828gSSNZ
	MFE5FLOUO5nd35lstTZlnE2jq9Tmatqt32oHMQQc34QVKGftQ2VrvpK+719bwi706uiBXhBTdbx
	wlV5YTj/ZGKmJxAQLTJmxxChrkL4+2jQgzwMgjBSjRx5+6dCiVUQBK29Jl40I188Os1xV+mFim1
	quZQNtt9v0tedrhbuF5yR7XZ5fA
X-Received: by 2002:a05:620a:1b9b:b0:949:6898:2e4b with SMTP id af79cd13be357-949bab47043mr7506936585a.66.1796316839324;
        Thu, 03 Dec 2026 08:53:59 -0800 (PST)
X-Received: by 2002:a05:620a:1b9b:b0:949:6898:2e4b with SMTP id af79cd13be357-949bab47043mr7506933485a.66.1796316838873;
        Thu, 03 Dec 2026 08:53:58 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:58 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:49 +0100
Subject: [PATCH v4 14/14] media: qcom: camss: vfe-340: Report the address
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
Message-Id: <20261203-camss-hw-ts-v4-14-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: I_RvkLF_aqUHemYULXkgreDcdWw0I9aq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX0ABiqtd4XpCc
 2q9IZCwzrqiSoFVFG0i2kb5KVNDJ1X+nGcaWFY4FeFwuyekeVlp3f0gP2wVyh/7rJ7c4Wqg8bzh
 pFGv5RqdePf6CqSfQhcOpFnJBqDxcu8O3dIwldvjuXbDlQj0AapPdC5yo2uCxnsssqRFCbOFGrg
 dIjEuvAom2M5+V7uUQuk/pKn3oWjb/Y2gibdc8sk+KlSRDjqIU0NUZRAXpOpATcRT9a/gi3L1Ye
 xFrJxXiVIlmKIrjq2VG82tcCQ6qKqI7FEmALKgEzuvi37aHXpeC04FOYTowbQSSVhHvmSJWTC+s
 UJOKJfIMHMY5YYK0rXtPim+pJMTqa6wFkdwhDSsdMCcMLbaa7fZNAMKYk2W7ZGGlC6ybfeaYJ+t
 QdvQ/SgVKzh7B5HI+lXosFuTnxf/mRs6F8Yi4WvrHeUwWKdMDFyOdcunyYYpMZxvU9dNqYMRlGv
 TNBUURANVEdVONQo8ZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX9RSSjyErciGg
 h8NDK6jwnVYUjkryeRo+eZiylU6ota1bjdBULxMtcem7hQCPKYB0fNm3fFMXeqFQOskHYxtjhZl
 dXoHV8LX/TL1BbqJazWMvRe22xR4u1s=
X-Proofpoint-ORIG-GUID: I_RvkLF_aqUHemYULXkgreDcdWw0I9aq
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b119ea7 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=gyVf6RCMiO2D4750RKcA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

TFE write clients report the start address of the frame they are writing
in their address status block. Implement the operation reading it.

Documentation for this TFE revision is not available, the offset of the
block is taken from the IFE one, every other register of the write
client being at the same place.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-340.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-340.c b/drivers/media/platform/qcom/camss/camss-vfe-340.c
index 2526d568686db06a233f0aabe4bc176e4c440ea5..00bdcef55cf2afa43c4dc829c918ce43fea8b9ec 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-340.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-340.c
@@ -72,6 +72,8 @@
 #define TFE_BUS_IRQ_SUBSAMPLE_CFG_1(c)			BUS_REG(0x234 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_0(c)			BUS_REG(0x238 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_1(c)			BUS_REG(0x23c + (c) * 0x100)
+#define TFE_BUS_ADDR_STATUS(c, k)			BUS_REG(0x270 + (k) * 4 + (c) * 0x100)
+#define		TFE_BUS_ADDR_STATUS_CURR_FRAME	3
 
 #define PP_CROP_REG(a)					(0x2800 + (a))
 #define TFE_PP_CROP_CFG					PP_CROP_REG(0x60)
@@ -257,6 +259,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 	writel_relaxed(addr, vfe->base + TFE_BUS_IMAGE_ADDR(client));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u8 client = tfe_wm_client_map[wm];
+
+	return readl_relaxed(vfe->base +
+			     TFE_BUS_ADDR_STATUS(client, TFE_BUS_ADDR_STATUS_CURR_FRAME));
+}
+
 static u32 vfe_packer_format(struct vfe_device *vfe, u32 pixelformat)
 {
 	const struct camss_formats *fmt = vfe->res->formats_rdi;
@@ -378,6 +389,7 @@ const struct vfe_hw_ops vfe_ops_340 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

