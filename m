Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566286;
	b=a8fgeFVXcVXp8WoCj3bbln0iMPHTKKM0QGnoOVW5jOwuRULzP//JCdvZMz7z6oKw9jmK
	 gx6faX0UVRENEUz6BAvYS8MmFicw2ZKzBofmOliPqrAhqUzNSspyqMPCtZh+yIcA+JyBn
	 36yJMD89ZowaglqzYr1f2QE2mKo+MFqjtc1m4KoGkiFv+sSCIe/S/PX9QvEdfYqCc9WyI
	 mWRaH2BYINguzNvoeSXlBiMHmARV6d6TuaxRjxhpbYaGpPRN0PolQ9rXw7otOidbQoq2i
	 F8HghwxgZ/1pGoZFLkCRnlUxaPsumDJJwn1oao+HxYnSJ+ypm0kfGCb839ETIIQgHDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
	b=KgOwgwJrlipRM4bfI0+nwPBS7PgFzT0CgjPFxrZsqaGEqX8Rvw28lUc/34Wfxx+zrzt2
	 d5KxRVCvOCtVj6DiHFErmDijkJsqDzQ1g4yOiMmFzULZhPctBQMeGudsP/7Gq8EVXmsX9
	 C5L45uRTGEJw3sG6ayOMtTkZyrOOA7VI+V/6O9POAxjz4f0VabqTviS31NNSuoZE/abZM
	 g2jFSnMLAfGxNitgUCfhlevCKYbrMN22r4yqqOf5t+tTsd2RwBvCKSZSwH+U4aq2pA9dH
	 hZkeex8qUOTHLfn/r+Wl3en4cFBWrUJU4FamDeMJml7GMO2g88zu9/kw7L2eE5sQhmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315F8606A68D
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315F8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBxMQ663001
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=; b=UuEaq1T1FSJIGmZd
	UgOVPDpcIJcKAPZHYUzyvqC5gZ8t0j2rtBLOoHuWy6hGkyNk7iIGMEDJV98w9JUb
	kqkCK/r6fVI2EWeDfiDY217oUB242YkOLMkjYZUzoJxt8TbXHx7w9WTOs1wLzO6y
	Ye/VczPuGvzx6ZmrUJdYJdXWSAh28tn4DqDiY048EhcMN6cS/7FZUFa2ahoBaHvy
	gjPlMK9pwWtUapAd85S1dvDC2o8rgDjJCseRHmf2B8ngQRapYI0mG4fojORYT3Xp
	4tFQTZ+rMliEfAXvCB5BfzBb6TT9JtCi9rcNtVL4ORyskHGiKoeuHUbF/iVZ5xSR
	65ob/Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8nw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so1261583785a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566283; x=1799171083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=JUGS1rMHEsg4OMlOTc6WoidacXi4vo6Fd2EG3I9oabpB8sU9jnwg9QiKUnwb7YHuhZ
         qzHwndbr+Zqyl+fACbj20P0R1nXKLm/HC+7Ug8kAgS/a6sdBZ3XSBgTjgliWl7IRYbWr
         x5lOgZk6qNDAXPfhWCp0CpxCxr04rtCF9g9ZbLZaqq7mdzAM6ipC1cNj6e5JrOma8VA/
         H+TNIGkoJ7qLIGXIyq390fnZCYHKapMDwYLFpYSk9tBgR8PMmcjnEtPvlfxTVP8qN/Gk
         M0NFoPKXin3maoef7CkKVKqAGz0Bj0edXa1wafrws9kKoZ+QxvBuR8rpg/BFB07QPsBT
         6dOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566283; x=1799171083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=OvrFSJj1K6raVlNm/BWTxDxsPl2JBy+fcn+dK1XxUVWuq7aEZvlzsz6GX+ar4a9FGR
         SdEBojENtJQa9khx2lXfZrVfgVaTXmwiqSNgzC+bWQxxkQ1MRkIa3qLSD27TlYHZktOf
         FQKc/v8DRTD+qhjQwsq0iuLbbJR7fNMxbtLv82w5jP5BNrVA7Tj+8w4e4xlTTSqLQ+zy
         ilTI5V+4rFNUi0ZEkownGR40ZenBRvxe7BGvSZXSZW4J9aq2h+exmkGgJpMQnkqg/l+x
         6Fy5ljrzKmd2aFz5Tz+bmsFoBlEbA0aCqR/2gydVqMDoiLYwvSHhaHMBR7omBqeF1Hgr
         VVWA==
X-Gm-Message-State: AB4q+uFoA5WoZ/tcLi8Ytq4jU9pY0eFCHT+3WTWZEVPyG7MC3nmQhJ4g
	Z9M2jIMLlzq5KKjjslplzYzZMxSK9L5q11ggwUSB0U5ZYLkvgOjo909IRLQOCxQOiMF5m/QEoUc
	fKX4kkija9qNEP/s351XCXF5svVtmpSnZrTNsQxo6OpauKQy21w8gmDisbTEOGeMdLUEc
X-Gm-Gg: AZFdTZcjYSyaPQjXCQtm4O9djbNccL3yNOwpBXUd1VaTuYO4PMXPLIT5jInBAeRPL+L
	75co/trT4G9M5cAHWgNHUMeF0UcQL4H/j2kP7k+b8jGYPC7l3C+wNZU+BgGj6eHJnk42PySiR+Y
	9jsEFt2LuYW3DtWR9b0ksNVzc9ffrIPW12QpbguZnIIQnFZYFMDmH4yHdHAK5fo5rOiZe8AD6KJ
	vnP9IC8ufe+iFyd+Wve+/hvRbwLc32mjANc31DTc3eQTHRT4NDwgoHawVSrZg841PpsDFvM4s6r
	1MTxwUE1j4WWP/IogXFehhXiifqUhmE43U3oi+Vlejq4llkXho68KwWPbeyGcpMz7wRqXmh2m1P
	y/N7JidBTNvmVYphDuGlmU/IFHg8cCpg7HduSF4gq7+nHYygLGoQJDHAYDhzfizL81CHx5atHaH
	x17bl6BtH+timpligeIHDlfnI5r/qVdNGDDAyOiKd9upp7qmA2n3btGpGirW6bj/BaMGTIiTIv
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732484385a.53.1798566283356;
        Tue, 29 Dec 2026 09:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732478885a.53.1798566282766;
        Tue, 29 Dec 2026 09:44:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:19 +0200
Subject: [PATCH v3 3/6] interconnect: qcom: icc-rpm: Allow negative QoS
 offset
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
Message-Id: <20261229-msm8998-icc-v3-3-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1569;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RxYIAk8I5KcplH/OGbe77asZ0ABDuSRg+VfMXk4SEX0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F9dJsA7vtpUQierU8zD0ZPyVPsO88LmQtj/
 qhqcMVGKzOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfQAKCRCLPIo+Aiko
 1QPoCACWc3m/kwLFHR0cdg7EXG+dZIXvyqsAI4esHHsHTPfkMkPP9IRGYqI5CvJkHZmpLfKY4Pj
 /dz82gyNIyxzzEfrgvGU2rFD7YOC2v/S3PzdFp/ufcAkwAbZwJLR0ElldF1GCPWWvlfSslLXnBC
 mWEpcWA6+YjJWv1oNk+DnNhvmB9PquPyaBZrXvuyuPajh7mmdRrbn+d6zZ5lh08sfct/5ZEWnmx
 tO1HPfUA82d5WY4v/ELYad+FeuqlCcj9A6w4Ik/taGWaR8ZrMK6vPzakrr7Y+hbJu0Jx9j4cvCs
 VIwNmJ8+gSVjZ/oWN3eWYYAFvqc841JR3NlkvDiU9WxdiKQn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: J4e78EK8M18hXE2dnp8T0h745_Ys-4HH
X-Proofpoint-ORIG-GUID: J4e78EK8M18hXE2dnp8T0h745_Ys-4HH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX5cMjqT5YV+xg
 wEP/n47yuJHhiVIeInQz7njCssMICT+vumkvlL/cGAutC5M6QOeRONfWZmmsP+ZTPKHvAM0GQ0F
 dRR7/Gd+adY/X3H22gh5ZnOPzZRziGO3IaJNp3rRPmEHkhGI7cFdts5SNkk7UX+e/x6EqOC5VHq
 3IwPTF56Tj/TVcPjSnu0Kkg4ZCCl8beo7TTtaEClewSyAmKIgP0Tj7Sf6LWql6XeeUZGRSf0thQ
 VmkInAApaki6podZRjWZtpElJ8EhYMFq6OP8booUE/QW2pbt4DcFOUAMRTC+qduJL609ODnIsEu
 br1sMLAaHhNPeso3lbEmBjIN/uU+eEz+q0L2FcHlwlhaT7tOH3gUcc4cJypZv2lcletGKecTbAy
 poYRwJdsynvQ6tynss4kH0GUTgiIRlghI0Jr58OhuMzgoklgHdJOs/k0cSn+9brRQHYbrHFrQyz
 xy5leO28sBzSrWuPrNQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX8E5qWQM+ydTD
 k8JbrJYtaCgvZB7RQ60Tw8DK/Luh5GG8xdItqKhA4vX98db7FBIeD10jjFFp2R1up7n7II7Z5Xq
 nMPdXWav0BEDHBabqoIHXNiopRVbj/8=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b33f18c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=elLCU9-XzFY9okJIdEAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

From: Konrad Dybcio <konrad.dybcio@linaro.org>

In some very unfortunate cases, the correct offset of the QoS
registers will be.. negative. One such case is MSM8998, where the DDR
BWMON occupies what-would-be-the-BIMC-base which we usually
take into account with the register calculation, making the actual
BIMC node start at what-would-be-the-BIMC-base+0x300.

In order to keep the calculation code sane, the simplest - however
ugly it may be - solution is to allow the offset to be negative.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: make the descriptor field signed too]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.h b/drivers/interconnect/qcom/icc-rpm.h
index d2c5f45eeedf..1c6b77923dd3 100644
--- a/drivers/interconnect/qcom/icc-rpm.h
+++ b/drivers/interconnect/qcom/icc-rpm.h
@@ -57,7 +57,7 @@ struct qcom_icc_provider {
 	struct icc_provider provider;
 	enum qcom_icc_type type;
 	struct regmap *regmap;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	u32 bus_clk_rate[QCOM_SMD_RPM_STATE_NUM];
@@ -136,7 +136,7 @@ struct qcom_icc_desc {
 	bool keep_alive;
 	enum qcom_icc_type type;
 	const struct regmap_config *regmap_cfg;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	int (*get_bw)(struct icc_node *node, u32 *avg, u32 *peak);

-- 
2.47.3

