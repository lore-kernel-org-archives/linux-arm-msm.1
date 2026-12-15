Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352242;
	b=HcA19C5r6ewYUQjbrtLi9P2eu/Ebf1gcplDwT2kR6RMRC9s624a0KkoE/lShIokP3L17
	 r01yBSKXBgPFAVg44ooTyXksZ9Z81t9m3BRmirFlBFNb2LRMheOZEfHccjqzG/hsuCKvP
	 FAYuSuW6CBZNI8P7krctFzO0vfIMkZPp+sw279i4SdUNrcp3ZymzzExlLRxpR7CigwLLI
	 +FJk+sPaRvKGEGM2K6NfMXaw/5cKoXdsge3uuRtfRa7jK7ZWxY8XMRwCbuWjLdb8Y1qTI
	 9g6pWjYS+H0fvOmgRYao+A36hsSsZcm9ILIa66V8wGccaVlirMgqDqRBJrbguCva3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
	b=WoSo63I2cBLsnJvD/Gz3RCZqk5enr73k7vLZKgxmW9jHv5zovLzYpRmEyxqz5oMKVfAO
	 lQIjNRqFL7Cbo0sfDoT1WMqzHDgqygVhMUhxa6Iq/67wTF4PGBZRV0l/hhtpWnY1a4eUg
	 j39uVdmxMf4Bzgqi7q+phXI2R2/2tCi/4vPopO5WAbawrKC0LXTk57WPUV5XWjQQWw5vV
	 rOSffvr8tC/P8jQX/8PZpFcoL9bvqm2zXq+T0Qc9V2gnxIsrc86K7mNoHqSYw2wwKoK8o
	 bLgIanQMjN7xO3hatYOVFQ7uReh0bBBYbotp0SYtIdqGpMxH2bu/yhDtDH6iw4q/yeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WnxsxOJQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjaPqTsg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECD8606A336
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECD8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WnxsxOJQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjaPqTsg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Gtb1238507
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=; b=WnxsxOJQCCyEshSo
	w8FyqXF9gtIYguL3BREy/SFt3B3L6OHC/IJ+BnXd6WL7x0+q72qmsNwGP6gmS6hi
	tPbiWd9o0+EVD/w6K80UeS8V0yd1wwmFLur9V+zWcyE/9qqtLTZBJ5CW6GdQCjHc
	2BMCljVoJ5vn1eHhJr/orCD4lsx1ZzTll3JH1r1aVBKGlWwHSM8oLx5LDXEXKs7V
	HpClmeMkMY0U1ibICrOC5YqDOxcN8Xs0ZJZtrAYyi9zSCaBF8g/czmQ66sVuvG20
	eMw/R9PuLVgj0UiCVcTZ7YDstB3C03yOYH7Entw573TYIAqOaT86fKuJwMo7Qpno
	zojYHg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjwxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db10ddf63fso174920137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352240; x=1797957040; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
        b=fjaPqTsgrqsTuRHFTxvVlNkHIWYGWoN+c1FD39WzmWJeD3IduxY8DdKmCy/d7q2Kek
         +GP5UqD+DlkkFgF5R439L7FHGquBz8UsAy+8UH5JGFSeMRDXxbZO9ueePyNbtmk/u/Z+
         cSgVgckl7gOJugXtA7F6wV0nz96uUoZ+1K+IVarouLTm6o9Uu3SRStAppZKuGu77AcyK
         wuiC4tRPakxHN7/PLP9zY+AWYKObpDAfE1PX0dYmPlECu7QFTGpikNaaOfUzGXa+VPmF
         3999QU8TNbPIE7zka7V01EktYT05YU6jfAXpME4FP+4h7P6VW4hVN8XbWvmXWdLD7dAC
         qFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352240; x=1797957040;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N8noq5pItBdX1j9Mq7Maj6zRV/zx9TcUSlhlAO1QxxU=;
        b=aBJRQMJa+yGnbidSKblji6d55JgM4vfDOK8S/mF2KRf3JbgUc+NJrjRgFSexWjSjQY
         H6SPnzxjAH36NKl/BLCsG2Ja30lso5zFijQ9vYVlw02f0YM29T/Dd8IblgK9OLvWwbWk
         IPube5rFyq42faj7xiISlrHfZIgn15pxgvmYa2LFYjsCSi7aCOQIjgbR1Ve25+ocqMCW
         iQIuySwa04CtcKHN1+3X+6AEhaFQJb24Iv8OKY9mCEh6Y8X7SBgGpWhdmjPscSUMCoSu
         cJvyjb/sx65mybgcKEKEwtwoWpAMgQvqLeVCY811+Agjho0lJS2CG2L3aLS/Y4pdwChB
         8v/A==
X-Gm-Message-State: AB4q+uFLVs6nAuJMm9/U8BxwAaghnwFhwawu3LHnPevYRrVKZ0QSjmMX
	n/ZnuYMN+dwBNjw9LLlztgL37KErHYBGvmLMp+6v3eVs1rjy5JvgMJjsJ10OGNtL3ZbA4z+rMKn
	yLIQY4RmpZVwv6AIOckZm80XOKkAmCFOizm4vkEdvFoMHJBIuS1vLKZznOt4HcInS5wgo
X-Gm-Gg: AZFdTZdcncjTCyBisoLkYKdEEjNJ0vzen8hx0OQwa+jJuHZFeL4B6sjmdiJbcpu9Cs7
	YdywuB3IeCF3eLYtQQhEfikqoK92SSOAgnkVSINXXgmOa5gQ/8xcXXDRFEwWlmm2IFFqeTSsRQD
	+OlfBJL0Zm3GbE750ipYWclk1d5L1xkNwpExJ6wOhnhQ9u2HdAP8Qu2/U/jGlpgtkYpJeQ04QX1
	yN2x7iCSLmhc/JBSqEyhsLkrsyj8t5EyYhuMEnz27ndUN0Xqq2d5ZmMkv8C/emNbAp3OiWT+YJS
	J0+euiAfD2z9Q3275DlSBe+NmRyeubgp8NK1PlzeSw/Edom0GZNEM1MZZo2fdI8IXKijobdxRo0
	33IWNEUul6oo2af4AZbmFKVeKBh6chAdxklOwXngxo6cNpoTTHXEVuXaNG4Om9GizZVbuArj6YK
	jhNK4szIXwBIMqvME9MyZLYT9dpgGbDt1Sr1YJNbfjxkDcMz5+ZjH+oe7cNrE22bI2nu6TrlDz
X-Received: by 2002:a05:6102:6d5:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7db8df4a8d4mr4724105137.18.1797352239651;
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
X-Received: by 2002:a05:6102:6d5:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7db8df4a8d4mr4724044137.18.1797352239141;
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:17 +0200
Subject: [PATCH v4 1/3] phy: qcom-qusb2: enable autoresume on Talos
 platforms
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
Message-Id: <20261215-fix-qusb2-v4-1-0cec74b14d48@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        stable@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GN9IIt0iTJ21mbZbxWSFIyLjKvBMosdE3rnrMM4P16g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWspqytYKNaYKG9CVOxJpMxVdTY7Rk76OweVI
 oYSfwQc5ZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKQAKCRCLPIo+Aiko
 1V34B/4y5VCH9QuGBuKmBugFsI8gDg3anV00FMq19fBBPwDr48e3C0z2sOqWYvTmUsNyAsiATjo
 FunEvja7vGTq7LBOzLlBXj1GGmIPB394aXV/C0DOXHIKZP1/Zln8ml6PvDi19SF0g9a8NTzxZcB
 wUeBcMsau3V71Ndx1BKvsBk0ITUz2y/Hby6hPplG8PC8319TsWWFVpkUO+8pF9sawnOyRQGqyWP
 El/p1GZcAVbiDa4uWF+LxssALxXzN9lFyAf58no4yFo3T0IFb3OuVpIQE8qAeu4iVvjkWu+Cg0k
 F9v6WIZtmsTgiVSjvg7kl4xXCBDJSXtMv+WlOMVg//WH8Myv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hd6Etrg1K9T2LJ-U_qrffbB7_UPjZK9M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX0v1dK2prLuGN
 lsL3wrPbc5brzuOO6SHrrWPAQYvKDeOHhQSq3ll5/qPMiEm4r4BAJm8kd9dVKNoRrseAK5QmO5S
 vrpPisHYVKCdzEgNVVTHAArh4hUjQopMji11mZbgPoKokXgM82LpxUG+yN+8N9OOaof7wLThMlp
 ABsQghUCww94PUCI0XiVOJF1CyhHyYOk+DB9m0eLwZ9xviVZPq3zMuhcQThMzdiVQ1dc57bJYAt
 mdPA9nMi/GQf1HYnG22JF7VNuDzjahMQuqM7K6ZYTiFL4JWJui69HN1MX2fdNKIT51+8U3x7rj8
 Xp4TlHC54tt01OH+psUshlP4dHl+floqZ2natJeLpc57a7m7StycFgrJ0/8ucMjfL+QOVZAbnbb
 LsJDBMlRprX91E3gTr2+6qKL7XGUGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX7MiX0iWWLlBE
 3/XLCWxl6Kv9yfjwmkM06z6koLTvA/TN2zgfEqpuYK8k5Spg619bcLem2hTp/tv6OJTsYL7A5TE
 /87lvxNh3RZ14a/ytFqmKdihxADvDoU=
X-Proofpoint-ORIG-GUID: hd6Etrg1K9T2LJ-U_qrffbB7_UPjZK9M
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b216b30 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=ylzyi23LCXELzvTucOgA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150065

According to Krishna, having autoresume disabled on Talos is a c&p
error and it should be enabled.

Suggested-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Fixes: 8adbf20e0502 ("phy: qcom-qusb2: Add support for QCS615")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 166ba67af355..25bf41d3428f 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -342,12 +342,11 @@ static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 static const struct qusb2_phy_cfg qcs615_phy_cfg = {
 	.tbl            = qcs615_init_tbl,
 	.tbl_num        = ARRAY_SIZE(qcs615_init_tbl),
-	.regs           = ipq6018_regs_layout,
+	.regs           = msm8996_regs_layout,
 
 	.disable_ctrl   = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	/* autoresume not used */
-	.autoresume_en   = BIT(0),
+	.autoresume_en   = BIT(3),
 };
 
 static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {

-- 
2.47.3

