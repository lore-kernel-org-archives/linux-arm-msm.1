Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205653;
	b=paxq7A30euaK3yv2aMPNp3eDieSIGWmqtfuqRsFRXhcTbP733gN5/mjCSULa0xYE3D4U
	 QUkpIRRDmhceAhuQZfOjrstslMjqTfz5aAjorEvw0F3xIkIFqQtWzUjAoD0rcXqHOusTY
	 AJ7No8fei1ii/N1I4VXewXl198xoYqg5uwRhtisKdyC3KvhKiCDLSGKqtWO9BNFsrXtba
	 qbpv8Ax19u9egbEK55F/MJ/DAqK9bFgdO1Q3cu+MvLsmUx1DDiPqsnwOb7xq11598+5fk
	 sqvEfkHWPFYGgzRWMPfv4mmIx9whG4jmGm5Wq8QSD9Yzf2JSUMsUK0cQcDn01FGzTNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
	b=TooT2MzZdrZm6xdhS2tQpYPPUS585J1hP3bqQivPaRQW5+Y1fHfH2ARUK9m4dbhlUFkZ
	 06iBTBoAQ/EXxLX635RvXVvlCammySoIUWIm2EFsQ114yN0WNcK3dJxTsextI6c11iWt+
	 XhzLf2AHCcdAR2vempINgJLm3EKFlMW+FRv9SatTAatIQgyBGPBvzVbghUqXPb5GsAsCP
	 y99Ges8NjDVxxXJlnm6B3Ibpo5KuLyOj9lmZAeUz+V8iu+zXDSp8qGhE7nGgwUEsS0zFu
	 vMyoBfEiXmK4HNn0lGkpu1KRf2uuMU3pq7MiwCzXgoFzcXWqdPXj+Wr0O0QgeX7un1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GG332B/4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56334606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56334606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GG332B/4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5LI2201527
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=; b=irIp17OfV5TfK5Ag
	nT8YyT4os1dVtH3lP+PulltTOXA1LB1TSlSHt0iV9atE4E2uBnbxy1lEnusheoxS
	HQGLyEsGz3EaC1kkOYGqu29dC3Jl8JkUqZrWTLsEMwA74himkEgrEGRCgUsrWk2O
	tYM2W27vnihuGpFuQ/y5hUhS2B6bz7mh6DG0/zjj6Xk1UHPVmjITAMvsmKwvGnAC
	My+HhTf6d02RWujcDuvilZId4Q+TXzflM+fXkAnI0HLWvkcU8C7mZYzI6ZD216up
	q/eepm45sBLkKYu4tLHdnjs7omUT4OWv2+xzWuHeT4H1e8AEOD+T8CgSJeO0H19N
	4XC1Iw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j7q6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:51 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92106c98714so241379966d6.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205650; x=1796810450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=GG332B/4/Xpx5/I9fFaBjyLUZekjxgBEr3yLv0qL9QAkaMTYEMFjGSbdJCtUX1Zvzf
         VH9tO4o73fZhQL5vWBQHTg83+z7fTKCTnXjhcV7AAeUrMU/YKF+2u3DaoV8WaCY4tb+b
         ZPK3e2gw1h6lgP/I1FZo8jaEA8SJBWlyVPswCLyq1NP9cW3ti89xo9ij3N6jMDDRA62y
         8vcvZ6bzWujYR3sFkHSzd66kgW6cNuGbHv+JzmWOL72SZ/e7hNmJqH9CCXfPi7fVVirC
         KGIca8TzMXojwXYCHQXyUJT3tZFe8ixfcmm5/HTldKg8xEH6sP4g14ud7dC8odHSRQVF
         2CcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205650; x=1796810450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=C3nMFNn4S8egvmjXc06vcFURcaFjSB9vFQP4iaU0+CF1uf2S9G5KHBWVVmmZZ2cHT5
         Yf4miLZwT2deqY1s085WBqLx6l4onGjPBiKW0KBmgQ2qR6CT7cd6JQmjX/tk2+Vhio7M
         2yjWHjO1PtvIPvK/53khpZRvDrpEak6OfolkeS0IK5LtKxuyGFXsWg0Kgjg81HMSDiUA
         fZ90KqhJyzhBV5PlSKAH1VWgzqiaNkuTyR/ZacRGnkCJjh5IybWSngH61OU0JL42numA
         EHxjyR+traAZHPhqqvzQ5yytVFTgJw0YXrGYMZOQis0bdbG2znbzmZkrQjt1/TKBmK8V
         lTpg==
X-Forwarded-Encrypted: i=1; AL+hErGb1rfa5anp+ZeoZ3iL5ciN8q5uc152as67FvcmgLoVbANlzHV5Ty+Sj6MQkkuMax0aIZpxxdgMEWHw2xvT@vger.kernel.org
X-Gm-Message-State: APuU4Z+IxDVDiyVn4lse2E8niqYrVuxM2bfeGdAZ9LGRx0pzLYSm0FUU
	/qXL5BugiL+fQF+QwiX71CZArhhWypgYc9/fTUg2mItejCqgpsRWg/NskAm01OMfi0k5PHmxDJb
	k9KIX9W1Ya8j8ccGg+M1dl8V5danp0TXRA52jODcrKCBNBVVQsqL95lo8ztzJO7PtwMDv
X-Gm-Gg: AZFdTZf+yx9F9H/CYpvp1jz0Yb4IgpadUTjLSidPlWVgd1E/TbFrMAyTk5RX8dGqP5U
	+lq2Z1xBXU/yX3lOq8WMFCr4uyBPvZ7Vl5hy48jcC5mK91XOQ5jvczfyEPRtbsyYNbiEHW8IgG8
	Xon6HLhqbEBqiA3zbJJGsAt5a1+XnyLVmY8EQT79SK/oinlQsmzl1fOKswg2wCP42IU6Qm4Px8H
	RSXUALRBtmkv/ws9YIasynuamkq79i1k1aZzRQntQ2oPQSPundMBHmPrKaZxdIOCUgt7EfgR27r
	4SqDKwtiqzTjoEdo6LLWBVZEg5le9IIzoeHqo107QLHCpZ/OE02Crtwa8xnY9ROWGdxc9fao0ZV
	/lKZScbHd/6KeT5q0/lIH5akVB/TMC1BjlhJKr0Vo5H8iykf/yx2EKPIuobgzZGzdncN1bhrhXG
	Z4zBHaT08Hp+ETi5NSW4i/iRAJIdOO7M0q5rP3WLUfMA==
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778173206d6.0.1796205650470;
        Wed, 02 Dec 2026 02:00:50 -0800 (PST)
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778171776d6.0.1796205649774;
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:38 +0800
Subject: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2844;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=25Y6GEh2QvCgTg+Uu6wDnjY2aCdq/87bTVSwBB0N9eE=;
 b=o8Pq/dOipX9GaqzUyK+wimxDYTB/LJWdEFlI/N4mDtsULUQdXuVUGxEzmcSDYqm7+E6nwoR7L
 eXIlqe+rV2IAXR4fFVAaY/5uiMnEsivBn9j1QkWaH99eKzB9u+5+7z/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fec53 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=phh4jVAsEd3m1Lm_wzAA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 1LNlSF00naodrK5Phe6615rq-HlONrIs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3Yhnd6QM/oqf
 H1tgoOnWf8FK/OSUSCr5MocAfiuktfQRu+ab7s0WklHRXeDBvDXcE+OUTLwUoN0ywc3h28fVipu
 X8nCScBqw6SryolkXDOFoDoa7PT2F+E=
X-Proofpoint-ORIG-GUID: 1LNlSF00naodrK5Phe6615rq-HlONrIs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9xRm09swQcQB
 qX+OcNIxdOyg6UKHpOgB2E9stx4YqmtEXFS/4DKHjRYABeDGxTzXqeMCFLXyzb7e/6NJ5Wl3/mx
 Zzayhz9nHZ86DkssNnk86X/4HAaxrV4icv2Cwn9Vq61d95bGJYOmBAGt9MCYk+DwD//o+3XHHbU
 rL3a47JoyFJEsumM8x2diymv3jJkgsGvcESHKM/H5xBgRfkaJJ3Jgkpip99D8H45gRlNAZM8rQv
 WTSKpa/ND4hQwD5auQs44R1987qFFZRPafhfuC2bCULucIJzRGtDTopSGoWzESF4Dymt9Pe4pbf
 Duo157ST4qtE22D9u9pKUjCzJ+QwLiAItd42T1LpVKuuKQVqhlYpUB4iEkfEqiVzSn3lCzcQ4Vk
 A3MJuOHVq9CzkPD0/5r4mrixRfL29CJVMgGsACRqHgu7rXmRr+iPqzcuQQhZ5L5gzH8DtteThSu
 QtBbtA3CIo+iRbgBAQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add support for SM8750 in the camss driver. Add high level resource
information along with the bus bandwidth votes. Module level detailed
resource information will be enumerated in the following patches of the
series.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af447855633e5dd46a39de9c 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[] = {
 	},
 };
 
+static const struct resources_icc icc_res_sm8750[] = {
+	{
+		.name = "ahb",
+		.icc_bw_tbl.avg = 150000,
+		.icc_bw_tbl.peak = 300000,
+	},
+	/* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
+	{
+		.name = "hf_mnoc",
+		.icc_bw_tbl.avg = 471860,
+		.icc_bw_tbl.peak = 925857,
+	},
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resources = {
 	.vfe_num = ARRAY_SIZE(vfe_res_sm8650),
 };
 
+static const struct camss_resources sm8750_resources = {
+	.version = CAMSS_8750,
+	.pd_name = "top",
+	.icc_res = icc_res_sm8750,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 6,
+};
+
 static const struct camss_resources x1e80100_resources = {
 	.version = CAMSS_X1E80100,
 	.pd_name = "top",
@@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] = {
 	{ .compatible = "qcom,sm8250-camss", .data = &sm8250_resources },
 	{ .compatible = "qcom,sm8550-camss", .data = &sm8550_resources },
 	{ .compatible = "qcom,sm8650-camss", .data = &sm8650_resources },
+	{ .compatible = "qcom,sm8750-camss", .data = &sm8750_resources },
 	{ .compatible = "qcom,x1e80100-camss", .data = &x1e80100_resources },
 	{ .compatible = "qcom,x1p42100-camss", .data = &x1p42100_resources },
 	{ .compatible = "qcom,glymur-camss", .data = &x1e80100_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aaa16ae154ae99e94 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -96,6 +96,7 @@ enum camss_version {
 	CAMSS_845,
 	CAMSS_8550,
 	CAMSS_8650,
+	CAMSS_8750,
 	CAMSS_8775P,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,

-- 
2.34.1

