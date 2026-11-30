Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052327;
	b=KWf/Qmd2171NI8H+DJevMSG1rWKNopTZTp4cWxYjUp+e2yyCzN3Dr7ij5LxaWHLMSAFA
	 FwCF0mc+2YMaa1a9uG9uAoNs0riYUZmyWN7k3MvH66pRuTNxjOVIGk5wBaXTK/5Y3Kcxq
	 BB3Xth/Er7zNe4aPpzHGuf0ty1uu+k5tmWZMJ2zgRQZp/DGJ9UlKtzM+MSLocBXrL83tr
	 dgG0iXLOGkmTKurlW87VMqgI50BI9ziHOsCHNyJxgSzip9t3TSB0cQLUOK8El9chAtkFs
	 uKChm445KsrkGGD9tqc6RIwk4t1ZHHHkC36TfOn9opyHsKjfkGWJI8LaVt/gVIqD7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W0NQmoGGcX1GOy6xlJbroKtU4ZmkanchE8TPH3KSHIU=;
	b=YNEkvCzJTuFBj7fYjlb0CdMQVpD5lGCtxqTFXWF6AbLKpD+AoqJC3DkSxSANTKr2qzf8
	 e0Ir7+cCbXrWCyjQ6AFs13yv4NKa9dkUK2a8Y+YcMLc8pAR1OfRowlULW3LCKIsyVUtXj
	 IrRAs9MrhzZqAu/qQ1ef4HCy0hFAByDHIgfY9FMkpSNj2W+2cs6qeRkVdlwvuGA6wUMhv
	 x8inBdqr0M/AHjEtXf7OEqxQq1Y6WYQXuZcQjxTEdGZGa5X7zKL+6R4fgRAckaaegDxr8
	 VFgTVs9jQz5Qr8nhmJgNOfcohffJdBt3x9CFDNGVjRZjmILj33RtnRyEAbyfo77+06Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POJTMJy5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZdapYTRW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902E6606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POJTMJy5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZdapYTRW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8aQc1058117
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W0NQmoGGcX1GOy6xlJbroKtU4ZmkanchE8TPH3KSHIU=; b=POJTMJy5ung3gmpG
	awef+WHc5ldjqZ4ZryHkD1uZY6/WsxzJOZe0c2koECFvA1ZLEIgmxTi4QbfXScOI
	Jxpbv0Dsazhj0hIYby7W94YwxrsSv53y5aQxnNdlW/QV5W6kt1qxbWuVaNFiqi8m
	AhWJ1VVtxSLPpUM/pEAD3VF09jPaWal/j+Ubly+DKHihVRBPnhe+r9Cq4Wz/iYX0
	hX4BzMa4LnV7VSWWBY+rLu8Qq+HulI6t5eT/3FKp4cvyKtUlbPsYBtXj7gAyT2du
	mvACTEH6vmWF/YLyjwvMMZHl0+cZ5qFXY4EBxDpaUkMcoKhfgFXctb4USfX8NYfa
	80ekhA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhxe3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:25:25 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0f1c06332so152946947b3.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052325; x=1796657125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0NQmoGGcX1GOy6xlJbroKtU4ZmkanchE8TPH3KSHIU=;
        b=ZdapYTRWVMvbjS/XvvC0qNEx8YA9p60Yt3JMMkKQovg9WYdOkXv5TAZlWEQEhczN9/
         tUFEn/AUAYiQmzdM34RkGttTkI1AjY8XDsHi6OJbXJ2ULcqvsl3QoZWhec00297z0t2Y
         v3tjfFoiVVC41KfgyRtMkwm5bY0BVIgCaPpdtDstuG0JN8ZleCLFGXFICw4DHOxMNCLD
         YG3kHM1ACvX5QROs7UWZZK+0GBLFM+RQR4MT+IIrGJOfd8qPdxYT+v+MauiCZVYB3tv3
         NI1RyZjFmOfv19zvbIY4sZa/vnnXh1lTYagQTiUFMrVtVcBF9/C+mg0I+Qy9MRivIpBh
         3w2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052325; x=1796657125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W0NQmoGGcX1GOy6xlJbroKtU4ZmkanchE8TPH3KSHIU=;
        b=Dyf43ShJ2bzPlP/7X1EC8OlqIKivNxa/MM98QmPfA6LUOe19OilzdYT56h8MaNS2I1
         RaYj+x+9IQfxeq/YYpBF1bhg9TRwgaiz6lXm+6NGBDDRPcw1AvoRl31g6/pWXyb26W7Q
         //ofgLMWko8MHXPPS42TZekgc7Vy2W9RRNqTatV9zv0DpVUOdhQazZvSNdZW7/FeRC5u
         6MpuPWyFtB9vcYDI5BSrm/J3/HabHO1t7YWgSyGurggsKFChcdJZ1i5YAlQ4Em10Yitp
         IGWl9UoEN3RA5FS6bfO6F7VfMcdaPP45l6C81zpnGg4dNnIbuK/w88eyFhk34vobUrZo
         hxTQ==
X-Gm-Message-State: APuU4Z96cvB2Nm/mKgVb9ek5x3KXy2FrmA3BM2nqiBvfbnp6Kl3Mpyau
	RZpK0J8NYtaeNgsoUkDVMmC2avDDVMCVBiqmvoEdE1RFifLj1mJH28aWDP8ugJzz/BAotUJwbbU
	uef3RX7OC4rrXvWEuyq1nypXNMpciauNSPpNYfehG4an0itBD4TH4UuGlBsC7Ayur09l7
X-Gm-Gg: AZFdTZeXgFs5bVbHY+XZQM0QCnnylBurFa7FWBEnDpt59vAhBqlPNCuKj5R0P/8TwTF
	BJhAx+UhIjSmo3tqm4noj4+D4vc+XNERmbskEa1iYhI2rRz7F2dBz8Z2KUZ3rV+OnFM4DpEn8QA
	PWuzkCs8ZuOs0btaLiiGLNIppZ3QbpUl8la5ubjJz3MuN7PChjI037Z2nSDH22N42iNbyHSQSEc
	ChZniShrBIc+cyRLn0wUXsN9C9k79w453064syR3lISRzmSNdWzEx2fpn6nj5yH2IW23LzUUTMI
	yfRC1xM3hzEVmu1kbjD2FXPeiTvz+TxpAxv/9fz96Vm+LToACNnm2JQ4wApZhFMgqZx+xXV3+m3
	Rfo+5pGg1xEwEvRvEfEzs+FkUAQpSYlBmHSKzip9pXs5aitFKC9QFu0FTQFZJJ+q3fqUjMXLFnk
	Q/MfhIBkWsStyeH5WXPXIZuAGS1wmWxzkSbz3V16eGYB+4Q51OQ1a5uDaqxrAgLUY=
X-Received: by 2002:a05:690c:3607:b0:8b5:6e9:217a with SMTP id 00721157ae682-8b5204a997cmr152560207b3.31.1796052324559;
        Mon, 30 Nov 2026 07:25:24 -0800 (PST)
X-Received: by 2002:a05:690c:3607:b0:8b5:6e9:217a with SMTP id 00721157ae682-8b5204a997cmr152559767b3.31.1796052324137;
        Mon, 30 Nov 2026 07:25:24 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm63615966f8f.38.2026.11.30.07.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:25:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:25:13 +0100
Subject: [PATCH 2/2] soc: qcom: llcc: add configuration for Seca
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
Message-Id: <20261130-seca-llcc-v1-2-c44750b05f34@oss.qualcomm.com>
References: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
In-Reply-To: <20261130-seca-llcc-v1-0-c44750b05f34@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Conor Dooley <conor@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3447;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QjE7A4pXFtSHbweANg9kTHxAUHViUbXgMtUcGvFim58=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDZVeREuf7RapiTQ3eYF8HlJ+AIpsQX9f0Ireo
 Sac4h7ZSUuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2VXgAKCRAFnS7L/zaE
 w8fuEACvMAZBkT+8NJdGh75VaA5I8m1e+2Ye3Rl1rMrjVQhhO/TwGQGPe4vNoK6xsMBOhICl5mL
 bBy8ZPoZiRP1Te2QQXGHSmyHHdXQRviWU14SHrjtPu38kWxBzB3HZRQs8Ndmah74rSBo/GB+KC8
 1WaUjUCNNai/8BuGvM4rUS+6D8dBDA1ZpBLUtAOiUrUSNV9PtA/AOjN8h+/1wnzcYNFusr4F+Px
 2J/VV8G2uAzXUG3OP7Fn81kXeBDz+u5p1HOhVdGdJwYPbvo5uoaQKjOLB1AVLqbt+kOQV9rdC/V
 Nqh8PxWxye1f80hf6J8CkyZNaCq1uHlgNROIV35Kpljl1pTZTdUp0A/TPH6ASZ98ZbzC77+7JnH
 xuzHzfdoA2Nx41diIjs8g1+9l30af8Mfxxwon+RObzIL2yNI5Uxjl5de8xyO8w0AzOSRFkKSNhy
 1LXBXagZHKZ1qrxOHj8FFVIapVrfHn4cOVFS29lKF+krmfgpUj81ZoB5ualG1AbC8vaqRjzCxZS
 bkZwgmMy3+HrECQrGDlL39Dxra9v0ob5SymUP/wL5AxtDMOVNLbOCkMCd1ljj/1miLMEE0o+AJM
 6i4RPaAWOXOk+a5g86qzDBGerkBgxA2D6Kh0xQPjnmdZqnI9Mys9VfAxVxBm9NRSYIWksdPBW15
 A9Q6/DLMTTBaL+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX0w/8E3u8UAmO
 NIGHP35RnP2b7Yofjq96veemdl+A75vWujgcO0EvT5QZz686uCJtjX4uEeMFPjLZPaPunbWQyLO
 u8k+JeoR3qf0lLYHOJJ77AoUHwQyKY+rM9brXDxqUoYpbbeCv76H4NHKQCFmXzZAkTJJTc1VdYq
 DPzOjxgGxys3+Gzjj0RT5N2NC3NC+48+AHJI9jqBz8hbmBJL6/zONop0TZ3OxJiERGQGd0+/O4s
 8tWN38HrkwDJbFdVASZlXHrQIoUVmXMcrgKFVDBcOCIQaa0LgX27ZNCI38mPAUB1gWmSRw/aFKp
 7f13MLkf1P+DpRWkF4BFf8VxqY66Phs5Tj05FMlKVFoUu3Zi8ZD4W4sPH841g4b+4TeWOeFMEzp
 SNqHa3oGVm6P2qVTk3EBkNoOPEpmnwfLeoEVNJrYIBWga5sHb8Yw8+p7roTU+BYjBJXlkmgYAJD
 jEoYPX0JkDs2RO4Y4mA==
X-Proofpoint-ORIG-GUID: sKlhG_qeWHz1FjVhCcGQD6AW7fBS5s7f
X-Proofpoint-GUID: sKlhG_qeWHz1FjVhCcGQD6AW7fBS5s7f
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d9565 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=zY6ujVONIcVn5ZkPZewA:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX+hpKSBopf5CO
 6V1yFKMdW6GUdo7hFR02SF0uYl4G3xLhQF5sj2Xj6PU9aH4Ltw/1t/Jl1LJkbHX/TurcqZE6Ath
 XcA1wasxq1WpzX0X97FLmGBt5fvnq0E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300061

The LLCC on Qualcomm Seca is v6.1 with eight banks of twelve ways. Add
its own slice table as none of the existing ones can be reused.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/soc/qcom/llcc-qcom.c | 80 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
index fa7407a0fd09c6b67241b71232a0123456d59584..82b39add52cbba069105f58b4880d2646cd41b0e 100644
--- a/drivers/soc/qcom/llcc-qcom.c
+++ b/drivers/soc/qcom/llcc-qcom.c
@@ -2528,6 +2528,70 @@ static const struct llcc_slice_config sdm845_data[] = {
 	},
 };
 
+static const struct llcc_slice_config seca_data[] = {
+	{
+		.usecase_id = LLCC_CPUSS,
+		.slice_id = 1,
+		.max_cap = 2048,
+		.priority = 0,
+		.bonus_ways = 0xfff,
+		.activate_on_init = true,
+	}, {
+		.usecase_id = LLCC_GPUHTW,
+		.slice_id = 11,
+		.max_cap = 512,
+		.priority = 1,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+	}, {
+		.usecase_id = LLCC_GPU,
+		.slice_id = 12,
+		.max_cap = 3072,
+		.priority = 1,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+	}, {
+		.usecase_id = LLCC_MMUHWT,
+		.slice_id = 13,
+		.max_cap = 1024,
+		.priority = 1,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+		.activate_on_init = true,
+	}, {
+		.usecase_id = LLCC_CAMFW,
+		.slice_id = 20,
+		.max_cap = 512,
+		.priority = 3,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+	}, {
+		.usecase_id = LLCC_WRCACHE,
+		.slice_id = 31,
+		.max_cap = 1024,
+		.priority = 1,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+		.activate_on_init = true,
+	}, {
+		.usecase_id = LLCC_LCPDARE,
+		.slice_id = 30,
+		.max_cap = 256,
+		.priority = 3,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+		.activate_on_init = true,
+	}, {
+		.usecase_id = LLCC_PCIE_TCU,
+		.slice_id = 15,
+		.max_cap = 256,
+		.priority = 1,
+		.fixed_size = true,
+		.bonus_ways = 0xfff,
+		.activate_on_init = true,
+	},
+};
+
 static const struct llcc_slice_config shikra_data[] = {
 	{
 		.usecase_id = LLCC_ECC,
@@ -4833,6 +4897,16 @@ static const struct qcom_llcc_config sdm845_cfg[] = {
 	},
 };
 
+static const struct qcom_llcc_config seca_cfg[] = {
+	{
+		.sct_data	= seca_data,
+		.size		= ARRAY_SIZE(seca_data),
+		.reg_offset	= llcc_v6_reg_offset,
+		.num_banks	= 8,
+		.no_edac	= true,
+	},
+};
+
 static const struct qcom_llcc_config shikra_cfg[] = {
 	{
 		.sct_data	= shikra_data,
@@ -5030,6 +5104,11 @@ static const struct qcom_sct_config sdm845_cfgs = {
 	.num_config	= ARRAY_SIZE(sdm845_cfg),
 };
 
+static const struct qcom_sct_config seca_cfgs = {
+	.llcc_config	= seca_cfg,
+	.num_config	= ARRAY_SIZE(seca_cfg),
+};
+
 static const struct qcom_sct_config shikra_cfgs = {
 	.llcc_config	= shikra_cfg,
 	.num_config	= ARRAY_SIZE(shikra_cfg),
@@ -5921,6 +6000,7 @@ static const struct of_device_id qcom_llcc_of_match[] = {
 	{ .compatible = "qcom,sc8280xp-llcc", .data = &sc8280xp_cfgs },
 	{ .compatible = "qcom,sdm670-llcc", .data = &sdm670_cfgs },
 	{ .compatible = "qcom,sdm845-llcc", .data = &sdm845_cfgs },
+	{ .compatible = "qcom,seca-llcc", .data = &seca_cfgs },
 	{ .compatible = "qcom,shikra-llcc", .data = &shikra_cfgs },
 	{ .compatible = "qcom,sm6350-llcc", .data = &sm6350_cfgs },
 	{ .compatible = "qcom,sm7150-llcc", .data = &sm7150_cfgs },

-- 
2.47.3

