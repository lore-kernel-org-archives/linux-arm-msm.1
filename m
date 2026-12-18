Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635149;
	b=DlJnLpegL0ugo7nuvkUJqmm4qCpPnaKYdcM8xKlUND/7sDlmU1QzZYEp6agw6JX2hpmm
	 JAL0m/QJl89rnOp0aMvKkV01ISQlDXnRKi1scxne+uAKNplhDoqPzdyIkOXZdh9Ql7mgL
	 QGy27OSoBxFcYbiqkLbesTVKsJkRDufKklc6YNMBNwkcjo64aigH3x+zsgZK2rEQKxihv
	 3QjxxO9n3+SZqRWeHVOsjlAb1XeFLwMaWz37zrq5Gw66tsYxrltZSgNtsyz814CMyJFzG
	 d9aglirt7tlSYvjEG7EzOdcXp0fcg18bkhJgSXLJ77JEHTpkz6YeBV2o65ZsO35u7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
	b=I5Ul9zVAizNAB4TFkpHbVoOMpCqrx96UYBd6DVcSU3Rjs2mlFOULDG2SNVrDqssK2Hp+
	 Jj8c4wwo0ldNWKl0cfxiGzEFj0zJ42GWPUgiAES8F+0nKOX55xJOXslBoMa3/GHw0fcPo
	 yp3bnmZLV0Th7yPB8uqdXp9gmfL7KuMtC/kxGynJ2OZTKileRZUhfaEKC7WWsFAWZti2T
	 8byf86rOaARluoClsnB59Es9joOVEXFXggHChFF1rNM6vDII7DOQ0GKOcE7bGgNT8lL2I
	 BIOy8yYU2miMx7TR17LfJzAm6DK1Jd35MmtA2qh5bxd7TeYVOViK93h8ET8jlCjXCpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfLUiPqQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379D7606A33D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379D7606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PfLUiPqQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJamEX3542608
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=; b=PvVEDudcfBP41Bpt
	Zb2P+/odaWhR/F1pJf73O5WYefBmqG8DFtyZyL7uxvkIGL6CcpVfwSz65bSEc5IW
	SW8LnkeQf5AMD1RHVmyeREtauchnOBWszMa1qA1nYCLv8+jn/FwxdKNjrO0q3DSi
	qYYBdqmTdLzilSNRbtVQjJZ0QZL7z2ZuOiBO0E0AvfHB6yzEzRdEXFAMsCJwFBvk
	AK4ULT2tsazaQp+Xs301uifTwD7jeupKkTTeuA+5Oz7uvifFJm1G+5CDfOaiSkPR
	J0mrElgjzO0MeGM5hD6dUIc5bbGqbaVMVbO/ofe6aqQna2QHBFJc5stWwc4zcv1r
	pHxpxA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrjyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:48 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18500f038so1808117241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635147; x=1798239947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=PfLUiPqQzK1QqqpP/wukEdaCGw5HsHZY5l8pLM/CCkiDNqRwUZPx9q+gC6N4AgHDui
         VodylKbYdtGZtqiTY1XZ3SiQCSRfVBZA3hTXnzILpyUq/2Ocg8vVRXraj4ibNrLpxL5i
         hes/GAn6To+4tetIp0RijIn7AZs58xplcHdSdjKs4bnKrnLleZE/ap1gQ3ttJBO9iXdP
         V6a7sh8gGRfo0pz0KkWu+WAneoG7Sz3XfyACX32h24nj0vyS/pnMjd2D+9YModHhWNHo
         YVZG62BRM50ghuHW+cLJPFV3X3Hjw2ycJvppv8Nn5syKU9rxADrZ6okKoKqwF8gqz7v/
         ZRgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635147; x=1798239947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
        b=IhRz7j9YOuj/O4GpAeA0HoWqpclm6TPgIR80f3hs26IiBqH+Bq3MC6xLJ160/KbhHZ
         W6hqFhcRWVNQ9X4cSsXdLHi1lPQJQ1syKUP4kIuImydHxkS6H7wCYYu4AGMOdqheRDuA
         wT0g2j5SkVKFauEBz+no8WzZmNYn5+ymzrajMCCqSrQR3tagMQaSy8AIymjubZsnqa7V
         ZP1mhQIRo8YJR2uONuJa8TpfPvUN8hl8vcF2wZRgtEFWKnmASvHPViKevB541nWPJXne
         uc51tPlX7eew6b0kkm/Sn25OLGUjgAmZoJQfdGyYw1MPComQwr5INTCtWMUQSoXo2JEf
         vjHQ==
X-Gm-Message-State: AB4q+uHsg/pk+MoR/igM1dlUJ9cMJSkmtYXR8grMHXte6fcxuRQ0kRe2
	+rHuSe9VPLpdMfimIVb6gnE2Ed/UdH1PHD7ht3D4YsbzVFYOQX1oeZgkRm0rcospVd6ZcGTAi4X
	8nlc5HIQfRIAkGx4Pq9xWVpg+MFA/gqM85Lrn/eCFjUpi5k5bJrHYq02PZD0A/34a4oJ8
X-Gm-Gg: AZFdTZe6myqjdDbKdC6BFXbsAGcQL1sfIUr/MQCSWbCq6kT1zXLD4K7t3f/Jhvitomc
	1iv21HLpejXi6mWjqB9z9gn0C4ib1HJfrYkBnTSFOLfLLjUTixdPKZnhbOzIiUjzPE58XMANepC
	mUpz4E/5yn6fTW+KIksf15me9kmx8Ki4XkiavI7KHVlR5fHkKkjfxW1f9mZB4rIcJCe/CJjp+rl
	nEYBFx+C97pN0VLFVQmaOAK/07sKuOz+jA4dUf8uuCKu8FGFtXA5HsvsMssr9N3I0KAhWessqBf
	lcYcabuO1fNjJvmid6D5n3uv3J0eNxENblZlA7Y2MFZGyeFidHoDXS9hXX2LmHdi+oi0jhIbydE
	elPntuAcPCXnKjkgxsXW2Zm3twr7Ry8awuVb3bGcLroeks8C7MNTk3v2Kuy8Fqtj7IuiiMIKbQ+
	lWivCt1cq8QKjykn3F2iifVKhCDTaZJMBWtO7JdKQnkRw23Kn8b0CqQDFZTPNvgVbVCMg1GagA
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69888137.20.1797635147544;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id ada2fe7eead31-7dd908b2cdcmr69824137.20.1797635147040;
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:45 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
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
Message-Id: <20261219-cpr3-gfx-v16-1-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwdv7lmip+1HMHlyQTum4qAqEYPQMZDSWGYt
 +gs8CtuFjGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HQAKCRCLPIo+Aiko
 1Z8iCACWB91PYFTDKlyeWXMOn6eIIhqR3AWScaepMWJK+88hyqD/mc00Ibod/XB5HemOKwfP/C3
 w47R7zM/O/NQv/IJXhIX5Z5JphFEiDkb0mlrD6sOr0gADM2Wf6wskFXTDDoRKb01muYMwDZiCaL
 gZuB9VLyrDtI8gk6e+2jUslryNyve/I/JmystRH7vaIySL1VpJpkBunK817q1T5CnEqyPI6TrsM
 VlUFufLJ4xC4RXACJpxRYXiQ5EAZWp0DizquLwNY1PQnyiOmqVBligSEXlrRPSZ2saWgz8EzR3o
 Lmq0UrueK5ZcEOXWq2huE8Itr0uZpxuLjH/ecR8bKBgSlMsC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: GoLyoyQkuvsZLCJefp7VCUdCPhHdpnUh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxWWLLciiKai1
 L+tYqrq6Lna9B9JhQq6Hc9XdqNJejRAzKqDkzLPFaYJ1rwOVMhtI14OvtMjxT7kQDb1tgcUAMBm
 tGyoJ9DP376f1lEfwvpG6QOal7LpThfldElFGvGR4FTHVIJVOdYqtsYM7aLFBcwYHJ+DwH+IhPt
 MvuDkja5MD3pqhQ9A2Yvegmes/YKnxq0eAVtjvM/2ra1INMhEYFugolozThuZhMHvf2stnLnRS+
 eddU4mh1Chy04S8jHHCR0ZZXnXyZWHcfwf4Wl4d1bnXE8LMf68HUNGsDa0wND9xtn43y9f8QpUp
 i9ZM9nV50RpOLpMiRWH8FJjEA0ndElgNr09Z9qxJzNUZtFjKbJlch+8cfyYkfnhLEAobcVc+C2q
 OEH30E0oW10Obk0a4eLET1avs0NE29vc5oxf5aE1pwQG6XAJjqjZsPALd+9XtmJfDiLmdIq0Pg4
 RowHVPNgQb2XXWRhg0Q==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc4c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=lTDu8XOu4M1d4wXkRaEA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: GoLyoyQkuvsZLCJefp7VCUdCPhHdpnUh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1CSKVIgX1XGr
 1Qrq40TGTn0ufL/IJxUjsfgyFgT77JSY5nIxHiVaakE67y6ztkfEVaS4beZhCIzThf0wxJB+hc5
 2bPH7YvfVFyo/WpjG3QOuFjUKrxU0d0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3

