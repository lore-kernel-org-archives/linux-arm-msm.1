Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799849;
	b=rbwZzZ9JWRJOD/XUu5IRcNe299kMXbBujfMYO42zVCYcTUb+iqZzxDOsG78IcfJrWuFB
	 47gRt+ye6zWuANpjV4VTpkPSp5AvZi9YMjws4jdsaITKYCZ0unh0T6wrvgGaGRnmgWojZ
	 ujGOIQKuqf4zEHC849+K+kFnkcbZow5ZH0uAoXxCAewmDluJTqQ6jn9fO+bTL9aJqXYiD
	 0LysmRrt4Vtrf70H2ZsyHr5C3yesjBnNkhF/2fO8pK91fxmHBtvuATGuNle/ni5xgGA7S
	 LwoVtCrZJj47KPjgjlYUKBEnMeEEj780cYYHx57+p/0LW78xQN4FVLu5pAIcqKDs+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
	b=WqIzmxcoKs/k/OHTsIaMzXSu9bOZNwRve1UBVqZcLPZVUvTgLyVECFuqySPuM1aWDRq4
	 ci1CiC2Ydy9yWDon5ozLd2xzioNVfooC6S3W1qfMGXeoM1LEQ4yKPRwzXDFttehPvIwqg
	 mH4E1uQ4kfWSdsaZcFzI0M/Qw61aOHEb3YE4jK9QVOUkCSZkvGIMsyJBsqsAUlpSn+quQ
	 tZdy1wfq7DVajy0e6WfArKNr2WiVzb/Xuin1yvBq07fLzhe1D+DwsUcOfaLe0Z6oVGVJL
	 ucY9Mt2SbgS45m95towF3AKsbtHC/wcrHlaazeAWdPt5O4CptrKBgdZE2tT1BDNo9Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPk4fYAz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPrHVI6U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA8D606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA8D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BPk4fYAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPrHVI6U
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94PhU73769867
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=; b=BPk4fYAzbKeM6wFy
	c4p1OX/O+SF7UyT1OE5VYAmzULdpfhV+tLYThnEPH/toFNpyru3xr4iILbqnrAPV
	3/3hv57oF9A/lBr+6cs+K6mOo4zU50bjwEES7UjMYbNezPTICIeFeLy5SLhMxWJ/
	FnKkMyLD1WphTFM/NKcibK0JzLBX8TR7W9DA2HxcbLOKm9x9LAqfGIjxvz6Y9m6H
	3M87fALn4zW2HMwzF+zX0JHo2kXYKZV46ZZ6zHAiqex831i4KLjRTkg4eYn/L99X
	tgaur2RxanRCMzOS7YefO8fbT8VLS1t4LbvfHxqCWF589wj4HcjHY7anjAgEvl4q
	vSXrMA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresa4fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:04:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso1893898eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799847; x=1797404647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
        b=MPrHVI6UDUAjtuBtqYatWVAFIzyUrm1pQ32SnjxGtH46DehxuCsYd0EzE5vAHiFZ6G
         TCqjmoa6aG4r7bitnXAdxcv3pvLbk7TQsqnBsWF9Pe5l8bmmFq8eXrnvFg8+1E/5YUkt
         4QcYI2LZ9vhc/Gi05SD5P9SPDGI3T8VWnAT2MmEI4sJujLtuv88bdNJ9og9Gb1dCziTm
         R6XzhwqHfzNrKP+dmF+Upm1amC5Qqw9JlqiaEVXwWySphQFgKDL+mY8mRdiuk8cqUiM8
         wvFJsTHUpMsufZCfCMeEW9Ef/1M9lm8Z9q4KnKv2ZD0H8kAitJi0ljx1X6w2yoFkDoeb
         Bzng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799847; x=1797404647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ez+ejKoa98McFBh0fNPKVQL1lf2+DBkMHU3DlQ6f5PA=;
        b=QIBV3B04DBKzct1Kum5hOtEHRumxQixe0zPdkG6Eka3UtV7Pf0K3ydD2gocuRSyJpp
         ZG7nNq5hOaPQMZVOAzqXycsRo6zSwnDR4mlA8du96HlHU0EDY0LIDQRNtzsFSXpnucPQ
         iyxW6JzEo1Qxl/Dp4qTJ8L38tFnRT6vu3nxYheN7PSgV4Q79BdOt5r5q+W0qt42CGUJi
         T/UbQcVwc7kFxAe8GLFojcE/2KbYrMrvY5ndiLf8yK3Px3Ob9PsQIkugUEwxJ/X/2CnG
         B4j0vJwq/MqYhgbqdmqxz3YW2MTwh7+JyjjX3RNjICC9jxQRPZyd723EDX4hTlMGa1O4
         0KzA==
X-Forwarded-Encrypted: i=1; AL+hErFODfPZbCMRH0EFW3SQnccHX2ifY0BQjaSQJGVghGk0qlywcHmwwjRO4K+gXAUnopY6cxxctk3DoaUZPRXb@vger.kernel.org
X-Gm-Message-State: APuU4Z8RAqFtAREe7CarMkc8d7J30X29rIa53g49iL5ME4dUgp3QcJyJ
	8lFGub04ggu0uu5Sfklk5A2yewD9USxpA9T6I55J4M1cjDeyTR11k/qqB2TpamMAZA5h4uZCM2X
	0V9dMXPk7uPhygfhC6oMe1yDQgPOFX4rd/zff+lofjQZFd94dnP4JrsFneWnD4fY9g2Al
X-Gm-Gg: AZFdTZdmUTPlSaxbgVeyxhC0m7XbQ6+yEdBX3nUwSqueKSWEorrCwP4OWzsZJz3OiD5
	EFic20DvKWWGVyThsRgbwdqkiBIRoJs2IaOW1yb5ckMmQ79bpQTt3ER8yMAAmTZ6JaoqVkALwci
	m/A1g74wZK6W5zKIyXDhpXauCy0wF5zCwQgOOtkK28T9gnKvyaGfwVq6/gtK14FqEXkzov6ZXNl
	1nFqH7x5CsfLI31yCU+Ryz/w2BUxx01yAxq41Qc/6r3uh7GWRoZdK4y++pur0ZNFghG4J5TiZCf
	Hg7iCldq8Fr3eHxIzwjZvVt7OQyPhGqJuJa6++i/cbtxhwsIrNAIDNFUmCxaayL41k45kaWmhl3
	L7CadHW9NIJb3oVPG60MhqB2bdQtBu67oPjicRq8NsHCyS5w2oKZgYcF0gn2mBBttgpqRvGVz4r
	DQSPIogczGLw==
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr3924912c88.3.1796799847160;
        Tue, 08 Dec 2026 23:04:07 -0800 (PST)
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr3924889c88.3.1796799846715;
        Tue, 08 Dec 2026 23:04:06 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm4812425c88.1.2026.12.08.23.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:04:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:33:43 +0530
Subject: [PATCH v3 1/3] scsi: ufs: ufs-qcom: Add specified gear support for
 multi gear scaling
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
Message-Id: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-1-8811e1b91326@oss.qualcomm.com>
References: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
In-Reply-To: <20261209-b4-ufs-qcom-multi-gear-scaling-v3-0-8811e1b91326@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX6knwv1TgDoHW
 zKB1IFekInymALIJZJLC0iAjS2f/3PSgbTOq7ABqaXUdcjgvBP1bp48+wmTNcpg+01lHXubn2NG
 hICTIdCqzViCG60nJq39bSES58NdZO0=
X-Proofpoint-ORIG-GUID: KpTJTLKAAec6d0q9ryett4RMBfZearVg
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18fd67 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=YzorNPvUMMs_jl1oJJoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX72uu5PXVIcmm
 r9dv2okXv9DPVkYnYFz520v7K1WbhxCw+wwN82+E1rJLszXGDD0z2hAayCJ4YMUFKKKgjI6KuzN
 Y2Gn8lEaBFm75SRXLwGMiPn30obTPrFh7A8U/do+NI3Dw+fD8R6k9ibjkkEtM6FTYqLB2K3baRP
 Pt9ByLREqfxZEFrHpl7sXd3kJ3AB12pLprXKCKAORV80SZjsep6BwbxpiZipASSJ9/KV5J9l13U
 q+n3MjE7k55MjGyHK1rQVWmWI9eeyc2iq3M/9dj6W/gl/C1h6oR0A6LGhE60/e4T+8R/7kGEFOu
 KP+KVhENnV7SNKkVbiqn3Fw7FVLwgabIDesj2HvWfoz8T/jMet0de6JNsIxzUCqIyXCevAnmx8Q
 a5vGfNyfnQv2RSPIyFVMKFqhK84EV/wHUAFCq1PYWcJyB7TaYZAJGRmLOqMGZNGIpmN9cwQ7uZn
 ah9ZbvMsjiAffDffnOw==
X-Proofpoint-GUID: KpTJTLKAAec6d0q9ryett4RMBfZearVg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024

From: Ziqi Chen <ziqi.chen@oss.qualcomm.com>

The UFS clock frequency and gear speed do not necessarily have a strict
one-to-one correspondence on all platforms. Introduce a device tree
based configuration interface that allows specifying the HS gear
speed for each supported operating frequency via the "opp-level"
property in the OPP table. When this property is not configured, the
driver falls back to the default frequency-to-gear mapping table.

Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..472cc4e63932 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
 	bool found = false;
 
 	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
-	if (IS_ERR(opp)) {
+	if (IS_ERR_OR_NULL(opp)) {
 		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
 		return 0;
 	}
@@ -2537,10 +2537,30 @@ static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
 {
 	u32 gear = UFS_HS_DONT_CHANGE;
 	unsigned long unipro_freq;
+	struct dev_pm_opp *opp;
 
 	if (!hba->use_pm_opp)
 		return gear;
 
+	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
+	if (IS_ERR_OR_NULL(opp)) {
+		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
+		return gear;
+	}
+
+	/* Get HS gear speed from 'opp-level' */
+	gear = dev_pm_opp_get_level(opp);
+	dev_pm_opp_put(opp);
+
+	/*
+	 * If opp-level is not configured in DT or the specified gear exceeds
+	 * the max supported gear, fall back to the frequency-to-gear table.
+	 */
+	if (gear != OPP_LEVEL_UNSET && gear <= hba->max_pwr_info.info.gear_rx)
+		return gear;
+
+	gear = UFS_HS_DONT_CHANGE;
+
 	unipro_freq = ufs_qcom_opp_freq_to_clk_freq(hba, freq, "core_clk_unipro");
 	switch (unipro_freq) {
 	case 403000000:

-- 
2.43.0

