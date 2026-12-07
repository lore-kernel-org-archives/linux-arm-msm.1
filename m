Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673454;
	b=Kb/v9D52OS/mWxeRpXez9NaPppDl0puBTYKwQp+oE1qmxL+bBDTJcnKLrPjEMMjVDnqw
	 3xCvOCvPlLFvZvL05ilPSWN27/q7T2nNJIZFTihJ4vrxRgUZYbRoKN4Vjn0IgE+00GE2S
	 JdI1VfoMJxNHIbO728MyO5BOn0aPiOR6Q7JJ8yDztzopR2mrkeTjEuDgVtUQpeQr39xve
	 Ns0HZHbR5FLyuVqMKq2POWWG+5iG+NPxUKr1/K0ykRSiq8CNjcjizFd7v/PJG5U377L3K
	 O0JGLyh040YYwJSILCDYYAl2qI22OL2aiAQab/Jwqz9b18oASz4cqBvxX3ZxXZkg4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673454;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=;
	b=AoWK0SquG1bzoiAf6gtmBpH+oAfkdqQ525eOErAvAE23Q8Qn/pE4YtySJ8OcLSTlbF9s
	 UDt/gE4ybu8ZfjpPra8PNTrctvB3uglmEj23fXz+fpW6qIR0TL7VHXCKy8VczFxXxuan+
	 hBEHJT6jJBwmGI7FLGZofTEmYzNmwiNI4v8+p6MrbnBVlN/VWHj1F3K//W/W7xodQTwxO
	 DD5a2F1khnEb62SuRQg8UN306iMFs9lQ2/5UK15x9W9gylVJd1Ji8Ns43DcRk+lebEeWQ
	 7OC2raRXAxuw0sPCM+luPYA7qvBxG6Q2mu92FR5o9s0rHjmWu1Jv0v0mI5Mpt2xynbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MxTayE69;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKmgaZdx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F18606A330
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 19:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F18606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MxTayE69;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKmgaZdx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVVc62059582
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 19:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=; b=MxTayE69LFfj/5jP
	r8YyTRYo+Cr9TW13G52V6KVeWQ+F7K4IaNLl4rOtyN1G0Ojq7mkScabNARmEVd+i
	xdGo9GMHACr+GEsP/v/8GJs1UAjKa6eodl7V99/RGV6xd1zm6KI9J3XWDXAta8zY
	d1s4/l8ntP+wS1NOiJDXuuM9wuqbmhMNDl31+HVCUP6GTKMxoRl8GTpBYB0X9l8P
	0prjoBZ+zq9M+4awrnnrLLiYVQO8B82DD1mXkYGe4Lf6mqq4duvQGv9hxWEn4Mf2
	ugCc9g7tuNvbO1EGMfg7vZjjx87XuiWmhAGr2Kdw+L3vXBwttcZhJ4+nSf6WMM0b
	69L/AA==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j387eq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:57:32 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862a5ad18d0so3948889a34.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673452; x=1797278252; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=;
        b=SKmgaZdxDRAAts2Fz+BGxlEWgl3hDGQT34gcALu4tOc+MbnxbIRT84D1yy5fPztanf
         KE0QXrKptDQN3BpuOcX4T/4cVoPAE6FQ5icFPZbCdIaKip5bBU2SEWLr01vk53zJa/o7
         wKoHeGmC/PIvFEM0i9gH3ocZwsiACHEqMHofjT9/0eB6pU+1AVqbsbKpRiiucqGhJKnv
         bdADX0K9ELWvasrQsZ4tGWtUteB1H4ZqLT02+DMeT9nZ8bIU3mv0iCZ1TzUcM2UPLr4M
         edGWGjKQeQK1msLZmOvDS2A6P18Nj7udK4ywekLCW5j77jDeHplkmKwhastNo9fYLY8w
         mMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673452; x=1797278252;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=;
        b=D9TyThj7yUVBehNNVLYJ2w3G3NG57eD/MU4wWa13fBH0XQfU/bNa2UdhtXpSFIa14Q
         mbJX4xNRGHw5kuK+InfEmEEo4TSDXyUmsanu/czpf5leLMPtx4BDfvMUsSHQq/9QGB1B
         ZSI7bJrwpg9uW9bpO3bvYqUuKIdA9ZDoVyVaKfim1ng9vkCkPFeKt9YQzhm+dKC2zLLn
         +6H/3zRjCQ/X4YFpfN0jcGVYPVKO6UqctFTDeXzEJXIHTZ0S3ruShyDIppPJPkHw573o
         LGx2AVdPA3FZmyKqUoiDpGYXhaHLRofn+k9n0j+BB3xEcJCuHWECGUUDMPbSBah3wcOI
         8HOw==
X-Forwarded-Encrypted: i=1; AL+hErHCRT94GzGd4hiFvqg6V6J+BH+raf7UnePMN5LvNmtj2tSYXIkrSjuXgGkA6sEfauEJMkR46it2YA/yG5Be@vger.kernel.org
X-Gm-Message-State: APuU4Z9q9t6RiovEwIaxoKzvpPPz1GeVkf6MZL9NzzOZCXhC/+bYWtDg
	bi6I6kWAgVlS3PG4wwImKeXDr+IXi8PJ8rYJ0PqXRfJklP8JCHyGNsvtjcoO29nFsPgRh/15ZNY
	2tqr1KSsOHVWYzGbDJNdqKAzGn5o4N7aZEoQH9UQ9CAt0vTPQJ0HUSYaOWiU6KFsJqDzX
X-Gm-Gg: AZFdTZezfcqWJlkk/mgQR6sNGIeDyfdGk1f8oBnSjOc7sFuq/XhslIKBZV28CdynUGw
	bVwpXLj4Q1OYvtqubD/0DRqFp6i/2deu98ce0brSLquql0SwGN41SZgaPQlBzMw5VpJhzUu95mb
	9vJYUNB5LTHKdCWY5z2gZIobrck2e7gBI1n4JTu628ijsC8SIfd3Ly62T2WEd33xhjLcSTwypcd
	QvmS+SlIT+r1gorTKO+W5dijL2Hzf88nIQcr5o8B4t1THlf56wKBLOqfWKdrK/FMh5m7HO/knB8
	MWa7MYw8UrtUYZcVJeJhBTvS5dSIFpOyibOXNysI3ilRpm3PF/1iMviWVk4d5UsaQMPEkvTAPaA
	i9mrIYop4pnTVUcNhrbY7+IyxXmepR5McwySLiQOZDsvw5En/a8q3H3WHpE+1vSXKBTsMOw==
X-Received: by 2002:a05:6830:25c2:b0:862:ca2e:918e with SMTP id 46e09a7af769-863f891029emr10481576a34.1.1796673451986;
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
X-Received: by 2002:a05:6830:25c2:b0:862:ca2e:918e with SMTP id 46e09a7af769-863f891029emr10481558a34.1.1796673451467;
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm11444535a34.9.2026.12.07.11.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 13:57:26 -0600
Subject: [PATCH v2 1/2] phy: qcom: edp: split power-on sequencing by PHY
 version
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
Message-Id: <20261207-glymur-edp-phy-v2-1-8248f71f56d2@oss.qualcomm.com>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10765;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=JH3M0zTjXa00i4YilW+T7O6L5H2VrWvOBaGNPOJvNkY=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrFw+plzZLiQsp1lvKYZQJCeN5eB6642L35RjUd
 LQMP6MZw3aJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxcPqRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcUzTg//VvQYZkhd4Qesbft+pfrYyriJcJ2vnfxW0QnsW1Y
 gvzRpfzHRZIFTj3YzYR9zWlvTagsyRI2TamHnH87iUgetT84aFwBKNAIEFGNqSYPUYBRgUO0WER
 jht0Ul+CUa+hOP03c1mqdTU6QKk2NFdcR10iWw9l3a3hqjRBQDq0vDsyOF6J72dE7WjkIoDNkwu
 sgxk5YER+1VEwZ+SXePn8VGZFCCtz1knlnuMwlk/Xw5OzNMRuMKg8GMs0bj/8UnLrEy3MMFLR4d
 WI2fBZV/QJw/E9r9b6YtEIMFtuMJjQOSX/wZRtx97zcMQ7aa4V37qdy0dkpfbJovBQS9SJ0lW62
 FndnrtvWFlhZaHweDQxQ0PHnz9WuRR9gN+oWyUPP+RAXhIU4arG0J6v3lF2o53kMaZCa0XTd+18
 j1DHvqKPG9b6sw2jnKUDYHdojAhDB/KDO+MWkx7wOvbbUHl8I60/gGLqlpQ3yfyrf0nO+BS06hh
 aa9l9X4Mnolwip1SmpBGarOXnoyMLlwOqD/6lGAxA+mmW5dXFFe2UmudywSKsvzzi5NNYZzz5NJ
 jI3A1/L+OA/91lcQNU7uEfwurbiciN+Z0HOZcWygEeoEjZefxieFAs7bVqKBWo8Lf56J3zrGn4M
 RjLqSBUsGayq2Wa3xgAS0HX47GbbbGf1rWMxx9w5M898=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX9tP5bhjo+HlP
 dFa2HuNn9DZvSlvS2DqIVorWuN5o/9V/7yIY2h4IH0Ls/jEJhjLlUWATNEuFcRelvkXYxoXOa81
 UBjIrbxkKynKrOBGLOeiObDeh30DvT+oFqhUZMae0Q7n6xj3X4OO3KeqVgYOrfqFTekjnUKZOXQ
 BAv/PLEGoal8BUT8++bIO1kVHjGyacZBStRNDyvH6NrvtosMP0d748njI1oOQjW+0aA+biXwrjq
 kaxt6+RTgQgzEY3+lr6soWCeJ8iJL+sMw9feSYZJRONKCdLn/GqGKOhxpLK5I2UDhejWmW3JYVw
 QMkNf9mRDzl5tNAK+M56SmkDwrP/UEsfuRwOijD72VL5BlVdjLR8Db+mZFNm9hHRI2EAyZTTap5
 PfXzDXrEMNXMqUpPbCbyj3OH1IdpawiO3vesrytGDsq7T81+cS40iCwZ9G8fytuX7jLwTIEaxNy
 GWfTv199OZkF61MTrsg==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b170fac cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Dq9sv3uMWgnwB1ACyxoA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: tox2WQStOwsQc388M0yPVOwBYnFd_i4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX1XDrQcX4iRJy
 6GJ6RNWDv4ig0tVgxipNc0A8/bl2qoiKfThXeeHyVQXCopnXiWQ1mHZEy8NCZ+O0J/xOVsbwCyn
 xEHXmC3Zk58ux3YufmVxP2PTsKdUSdQ=
X-Proofpoint-GUID: tox2WQStOwsQc388M0yPVOwBYnFd_i4a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

The eDP PHY power-on sequence has grown version-specific differences,
but qcom_edp_phy_power_on() still contains the sequence as one shared
flow. This makes it difficult to add newer PHY programming without
interleaving it with the v4/v6 sequence.

Split the power-on sequence into version callbacks for the parts that
differ between PHY revisions:

  - pre-power-on preparation
  - TX programming before PLL enable
  - rate/PCS programming
  - lane programming after PLL enable
  - final status polling

Keep the existing v4/v6 sequence as the v46 implementation, and wire v8
to the same callbacks for now. This keeps the programming unchanged
while making the next patch a v8-only programming update.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 175 +++++++++++++++++++++++++-----------
 1 file changed, 125 insertions(+), 50 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..69a17e7d1083 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -48,13 +48,10 @@
 /* LANE_TXn registers */
 #define TXn_CLKBUF_ENABLE                       0x0000
 #define TXn_TX_EMP_POST1_LVL                    0x0004
-
 #define TXn_TX_DRV_LVL                          0x0014
 #define TXn_TX_DRV_LVL_OFFSET                   0x0018
 #define TXn_RESET_TSYNC_EN                      0x001c
-#define TXn_LDO_CONFIG                          0x0084
 #define TXn_TX_BAND                             0x0028
-
 #define TXn_RES_CODE_LANE_OFFSET_TX0            0x0044
 #define TXn_RES_CODE_LANE_OFFSET_TX1            0x0048
 
@@ -64,6 +61,7 @@
 #define TXn_LANE_MODE_1                         0x0064
 
 #define TXn_TRAN_DRVR_EMP_EN                    0x0078
+#define TXn_LDO_CONFIG                          0x0084
 
 struct qcom_edp_swing_pre_emph_cfg {
 	const u8 (*swing_hbr_rbr)[4][4];
@@ -82,6 +80,12 @@ struct phy_ver_ops {
 	int (*com_configure_pll)(const struct qcom_edp *edp);
 	int (*com_configure_ssc)(const struct qcom_edp *edp);
 	int (*com_ldo_config)(const struct qcom_edp *edp);
+	int (*prepare_power_on)(const struct qcom_edp *edp);
+	int (*configure_tx_pre_pll)(const struct qcom_edp *edp);
+	int (*configure_rate_pcs)(const struct qcom_edp *edp,
+				  unsigned long *pixel_freq);
+	void (*configure_lanes_after_pll)(const struct qcom_edp *edp);
+	int (*finish_power_on)(const struct qcom_edp *edp);
 };
 
 struct qcom_edp_phy_cfg {
@@ -117,6 +121,13 @@ struct qcom_edp {
 	bool is_edp;
 };
 
+static int qcom_edp_prepare_power_on_v46(const struct qcom_edp *edp);
+static int qcom_edp_configure_tx_pre_pll_v46(const struct qcom_edp *edp);
+static int qcom_edp_configure_rate_pcs_v46(const struct qcom_edp *edp,
+					   unsigned long *pixel_freq);
+static void qcom_edp_configure_lanes_after_pll_v46(const struct qcom_edp *edp);
+static int qcom_edp_finish_power_on_v46(const struct qcom_edp *edp);
+
 static const u8 dp_swing_hbr_rbr[4][4] = {
 	{ 0x07, 0x0f, 0x16, 0x1f },
 	{ 0x11, 0x1e, 0x1f, 0xff },
@@ -653,6 +664,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v3,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
@@ -663,6 +679,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v4,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
@@ -898,6 +919,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v6 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v6,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v6,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
@@ -1079,6 +1105,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v8,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v8,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static struct qcom_edp_phy_cfg glymur_phy_cfg = {
@@ -1089,81 +1120,49 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.ver_ops = &qcom_edp_phy_ops_v8,
 };
 
-static int qcom_edp_phy_power_on(struct phy *phy)
+static int qcom_edp_prepare_power_on_v46(const struct qcom_edp *edp)
 {
-	const struct qcom_edp *edp = phy_get_drvdata(phy);
-	u32 bias0_en, drvr0_en, bias1_en, drvr1_en;
-	unsigned long pixel_freq;
-	int ret;
-	u32 val;
-	u8 cfg1;
-
-	ret = edp->cfg->ver_ops->com_power_on(edp);
-	if (ret)
-		return ret;
-
-	ret = edp->cfg->ver_ops->com_ldo_config(edp);
-	if (ret)
-		return ret;
-
-	writel(0x00, edp->tx0 + TXn_LANE_MODE_1);
-	writel(0x00, edp->tx1 + TXn_LANE_MODE_1);
-
-	if (edp->dp_opts.ssc) {
-		ret = qcom_edp_configure_ssc(edp);
-		if (ret)
-			return ret;
-	}
-
-	ret = qcom_edp_configure_pll(edp);
-	if (ret)
-		return ret;
+	return 0;
+}
 
-	/* TX Lane configuration */
+static int qcom_edp_configure_tx_pre_pll_v46(const struct qcom_edp *edp)
+{
 	writel(0x05, edp->edp + DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x05, edp->edp + DP_PHY_TX2_TX3_LANE_CTL);
 
-	/* TX-0 register configuration */
 	writel(0x03, edp->tx0 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx0 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx0 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx0 + TXn_TRAN_DRVR_EMP_EN);
 	writel(0x04, edp->tx0 + TXn_TX_BAND);
 
-	/* TX-1 register configuration */
 	writel(0x03, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx1 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx1 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx1 + TXn_TRAN_DRVR_EMP_EN);
 	writel(0x04, edp->tx1 + TXn_TX_BAND);
 
-	ret = qcom_edp_set_vco_div(edp, &pixel_freq);
-	if (ret)
-		return ret;
-
-	writel(0x01, edp->edp + DP_PHY_CFG);
-	writel(0x05, edp->edp + DP_PHY_CFG);
-	writel(0x01, edp->edp + DP_PHY_CFG);
-	writel(0x09, edp->edp + DP_PHY_CFG);
+	return 0;
+}
 
-	ret = edp->cfg->ver_ops->com_resetsm_cntrl(edp);
-	if (ret)
-		return ret;
+static void qcom_edp_configure_lanes_after_pll_v46(const struct qcom_edp *edp)
+{
+	u32 bias0_en, drvr0_en, bias1_en, drvr1_en;
+	u8 cfg1;
 
-	writel(0x19, edp->edp + DP_PHY_CFG);
 	writel(0x1f, edp->tx0 + TXn_HIGHZ_DRVR_EN);
 	writel(0x04, edp->tx0 + TXn_HIGHZ_DRVR_EN);
 	writel(0x00, edp->tx0 + TXn_TX_POL_INV);
 	writel(0x1f, edp->tx1 + TXn_HIGHZ_DRVR_EN);
 	writel(0x04, edp->tx1 + TXn_HIGHZ_DRVR_EN);
 	writel(0x00, edp->tx1 + TXn_TX_POL_INV);
+
 	writel(0x10, edp->tx0 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x10, edp->tx1 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
 	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
 	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
 	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
-
 	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
 	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
 	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
@@ -1194,14 +1193,90 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	writel(drvr1_en, edp->tx1 + TXn_HIGHZ_DRVR_EN);
 	writel(bias1_en, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(cfg1, edp->edp + DP_PHY_CFG_1);
+}
+
+static int qcom_edp_configure_rate_pcs_v46(const struct qcom_edp *edp,
+					   unsigned long *pixel_freq)
+{
+	return qcom_edp_set_vco_div(edp, pixel_freq);
+}
+
+static int qcom_edp_start_pll(const struct qcom_edp *edp)
+{
+	int ret;
+
+	writel(0x01, edp->edp + DP_PHY_CFG);
+	writel(0x05, edp->edp + DP_PHY_CFG);
+	writel(0x01, edp->edp + DP_PHY_CFG);
+	writel(0x09, edp->edp + DP_PHY_CFG);
+
+	ret = edp->cfg->ver_ops->com_resetsm_cntrl(edp);
+	if (ret)
+		return ret;
+
+	writel(0x19, edp->edp + DP_PHY_CFG);
+
+	return 0;
+}
+
+static int qcom_edp_finish_power_on_v46(const struct qcom_edp *edp)
+{
+	u32 val;
 
 	writel(0x18, edp->edp + DP_PHY_CFG);
 	usleep_range(100, 1000);
-
 	writel(0x19, edp->edp + DP_PHY_CFG);
 
-	ret = readl_poll_timeout(edp->edp + DP_PHY_STATUS,
-				 val, val & BIT(1), 500, 10000);
+	return readl_poll_timeout(edp->edp + DP_PHY_STATUS, val, val & BIT(1),
+				  500, 10000);
+}
+
+static int qcom_edp_phy_power_on(struct phy *phy)
+{
+	const struct qcom_edp *edp = phy_get_drvdata(phy);
+	unsigned long pixel_freq;
+	int ret;
+
+	ret = edp->cfg->ver_ops->com_power_on(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->prepare_power_on(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->com_ldo_config(edp);
+	if (ret)
+		return ret;
+
+	writel(0x00, edp->tx0 + TXn_LANE_MODE_1);
+	writel(0x00, edp->tx1 + TXn_LANE_MODE_1);
+
+	if (edp->dp_opts.ssc) {
+		ret = qcom_edp_configure_ssc(edp);
+		if (ret)
+			return ret;
+	}
+
+	ret = qcom_edp_configure_pll(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->configure_tx_pre_pll(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->configure_rate_pcs(edp, &pixel_freq);
+	if (ret)
+		return ret;
+
+	ret = qcom_edp_start_pll(edp);
+	if (ret)
+		return ret;
+
+	edp->cfg->ver_ops->configure_lanes_after_pll(edp);
+
+	ret = edp->cfg->ver_ops->finish_power_on(edp);
 	if (ret)
 		return ret;
 

-- 
2.56.1

