Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157516;
	b=h1wavDFDKhyOjdVdj01uIwMCbXHxgTpD03sxCFs9TS9HgKRcrn/QIQ4frXInMKpVLMoI
	 VVy9kDA3Muvr8OnUXJ5w+8gA8MKjXlVnnt+G66KBP73DjLpb9ihyH4azawjdhwhgsmWl3
	 UmkIssqwon3yTocdG4KAa3GsMfbdLkNI9gydl67rAbBmoPzi1qi6tINpMUiuqjmNmauvW
	 GK5p8/7Tx7892byYSWfmOUVQagOoXL0ZHA0hYi1m8v6YjizlvNAypLjoNdbPcGmqut0aK
	 Xz/qdqXJP7JWy6Z5sp6wSA5TnoBq2/UD/Aj5dU1rh3N937PDEpwgcWQk5982J92Aqbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157516;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UdXmYbEQ6d1uwtvOyIt+SScL3pk3Y+3O3HO3IvZO5U0=;
	b=lwjRDlKcObSCLY0KVzFnAxUs2dvS28ikC95jyA5Ly8jW8ZViHCw+A5zYcpi1O+r87qUX
	 jF216zbVYXVnil5vdwk5yRPxEwQq31R9z2l8gN7qyBtqJYX7ghAG6X9NXVV3JOv+OtP56
	 Zcgej3S38DDnlYmyCh2AloAt44BvyS8vKLDrKHOwhywsT7+IywFpN+rH97K6vRkxQLUG7
	 ayfigCts+0aXeggR+c7mh7DZ5ZPPbwVk6+R9kBPJp77+mlxV0MZ76NSyaB8PcnCg3ww66
	 sQTVT1Q3tcxQA1jwqzXmoNP5XEvTyeTDh9BSc4YWGDQPDfV26xl3Y9PKMEU58uzBh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOmD9q+9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AYm/l/gr";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DA8606A33A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DA8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOmD9q+9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYm/l/gr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BONSdmw2612213
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UdXmYbEQ6d1uwtvOyIt+SScL3pk3Y+3O3HO3IvZO5U0=; b=dOmD9q+9COFyQ9KV
	hxFA/YAEQMnCPW9j4MiYNcEfVswEQUdMjuP7TC2mRsnepReO83Et6YOVK8k8uYDd
	BEMENk6W4OcFSjasyHCR2w/ofhjFnM9pSpPS9mYAlCUH9YWV5tWykv2dS1fyYlDG
	BGlWeg91tsZ1SwF8mcYRWG+VDF6WuuWKLFWPsRR6VmiBGMoQlWW/t2SSTNMO79OO
	wOAMEZwh6RMLK1YCoU43Niv/bimG/NdLUfmwwLKKpm2axTFzuav+C+0jMC5iAhnd
	djXroTDinrb1IT903uA1s+WOVKJZFkGMqG5f8Q1sPjSv6gMR3QPC7j0qYlIkpaoA
	3nCxOg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w9rqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso474256985a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798157514; x=1798762314; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdXmYbEQ6d1uwtvOyIt+SScL3pk3Y+3O3HO3IvZO5U0=;
        b=AYm/l/groQUn6knur11tAn0A1RGzgIhue/ZJKfSA3Srv1Y0D9vzTYzzjZ95RphibOr
         O76LAL8CKarENWvNdU877HWUcsjn/aPz8yXP/6ttKJYBpy74TWMs1K1NklayYmX+yX26
         f+2y7a+2+H95pFD1c3vFdRvj5+6jSFhboSFwkTGgKD/Inha4ZyfD8rzO5eBBqNxvH+Ng
         4ot9tsfG0a9dpQr2Ec5UbyKl+uBUB90YT0uwr6q21jHcGcnh46e9GepyTz8E6Z65Smwy
         6JDSjDxzT/tSt7wKnI2mW0WJYeo54QvunSjQirgqHtAR5CDKO6lkEXnPVUMIJEBtU0oI
         aMKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157514; x=1798762314;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UdXmYbEQ6d1uwtvOyIt+SScL3pk3Y+3O3HO3IvZO5U0=;
        b=vkuADmqjrZfNR3HUbMVRrc0npzE0Bl2+M2AgHQf4UEm6BTPVxffiKumHgYLAk7qCA6
         xyl6ywpPr+GmvuBBoFWQfy2LXPbEEdwOhd7A2hlIebIvw4u9OXgSqHs2+gUMw81XCDEr
         JhFN1Aq1gBiVcg3vOkp2VdfRBlY1m2tW7lcC/G44ghoXTPtc9WXUM/8LWJ8r7NtTx/gR
         UuHOLCBqRVmNYX692R3rnj3B+8HZgw6+kvwb+6OUff6j/mt5CS4MKvZZuwhfQK2Yozz7
         zzKK4H22l5TlR6WlHEOFYGeGEsYoCAR7iG47t5Aw6AtFYMLw7HypKSckon7wRE+GswkC
         uezg==
X-Gm-Message-State: AB4q+uExIv2kVDure8MTiqU0eDhUygkTmDBXBNxdBE2UhG9Zsgmfft8N
	JjtZXr6+aU/XIWLpl1oNm+cRsSIUaVlAHvXg2dr3Ns5cbsFwAJACXGfZpzttJVkL9snXwXXFTpJ
	TjdMT0aJNTtFXhPeCn5g2SCiC8DOy+g4YagqZjFGhpn45ZzUDmQ3JSfOn4YW9Y4sc/ijzK55wzm
	Kg
X-Gm-Gg: AZFdTZcDL3uUaHhQ2pZL1h3U3v9wBtJddTvhBX8BmWE1qSriAQSP6Cs/Z6KbUGGL4fK
	+LcQAdPsTNZNpbw0YFn+LaVrWAzVP+2ZWLi6Ma0bvO8acQyUaCdZ0j/zEPE7qhyp/B+3debf2Ur
	EnMLBXfpDa2Yfeovm4YMhrMNp3UAx62s/qu+Q3uCWfe/oqgeOZTjx4rRj9UeV/fB1xiKyO5wwOk
	54byQMe806u2eamamKye0/ObP59XtsMEk4U3GE1Fi4Dkanvqm92+XaulCeOT4zmIE0iAKjFRlDC
	aLLRJmDLKgFlhv03aP39jpxxSVV09Pgo8LuKNrHR5pKeNIJ6R9kNendNmwL+GcImvdCy5GjxGV2
	pIRK5uzjP8hz1PwRZjbZ5p/Ffcgvq5HLAxrZ5pKAVwYDN6nEQ3Bs/Ix/ONoxzx8kMRUg32c1Tg+
	Yz/t2f/3d5AhODI1Pu5tDAE14shrtNSBDn2MZQWrDZQPfjQGcJjm2DGwxLc16Y5bhrIDRljI22
X-Received: by 2002:a05:620a:178e:b0:95b:1444:3e76 with SMTP id af79cd13be357-95b14444319mr465353985a.2.1798157513829;
        Thu, 24 Dec 2026 16:11:53 -0800 (PST)
X-Received: by 2002:a05:620a:178e:b0:95b:1444:3e76 with SMTP id af79cd13be357-95b14444319mr465351585a.2.1798157513338;
        Thu, 24 Dec 2026 16:11:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bfc3b6cfaasm31691671fa.3.2026.12.24.16.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:11:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 02:11:41 +0200
Subject: [PATCH 2/2] regulator: qcom_spmi: remember the voltage of the SAW
 leader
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
Message-Id: <20261225-spmi-saw-speedup-v1-2-8941a399a12c@oss.qualcomm.com>
References: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
In-Reply-To: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2221;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=gExDiABglzTAdIwVbP6dcuFJw5LQOBZofgpk4ZgbMzw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLbTBruLcHMZZCtGG9TzB3zzLlPAiSagmSoYPC
 rhB3yxG23qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay20wQAKCRCLPIo+Aiko
 1Tm3CACDMmSWKewA1MNJODYs9vQT1uihEBEoWCp+j85gSXaaQjD6Ada1GIK0Ojc3PkcD8efvNB+
 awEO1rP9VQ2rWSpuoN4iucN4MLw8XbcJ6ccCCqDCobP+lyayOonRS6gRwIatvi9ilKAvQySud6R
 NWYbbveDYFMgO0oq9zLaziGucoYzm9JBB2gG+rO4xWpPR7JBzn+OXoGgFeaXp2h1D4ddJUsibJX
 1VnsBuN5l0K9bYOeHAcFpU7VUeKdmw05VLG9w5ib8bY3TFvr/P51uWUN6pevQ/o91rkYgh6KDSg
 gi1Fn33MR6jBhckJshy9M4n2REnz5g9mbOnm9BEA4Z9wDNU6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: g7oeJZMzjccQgFBCC0hcLg39LajSjSvw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX1hu0cYe3K9UK
 VN1Fypy2sRxhvtJdtHZ48jDU+cgS46JLcznEczSMdKXiX+cRHD1JsSq9Iz/uMtjoeHRywYhraxr
 g4QFMP/0jpdP4PDnIkBGZtgGItz6hWs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX2oUoz2IhxAn1
 3frEJ5XE8Q8grknu2YoGieGn6InT5+/lXsVfnZSsh6MRJylitgps7PrTMxC3HJAfy2Ph9HBi3E0
 XGfClObl+MWTguZbFZFOmC3A+hPM/UqOvoF0k8vfnL2zkqd0EvPuuO/dLamdcd2nxfRaFy3dEz8
 NSEPbUvavbiaKuufon1PCubupRsEyJeLc2w7KPqkMhZgw8LhsmkAeN2eXnEuU8hILDdzvQHNvx1
 SUrwXHxoeiuUUEBfXre+00DZmEOIKA8zFBhCJ/QHRn6WIUXykOydPgHo7k+N0FLLEGX2BD2uekS
 etud1LOdyelo9z8Z/ccVs0XlAfTN9KZpHSCO9nK/xv3yQio8VFhxRrE+MF0t1T85M1BcW7DYZdY
 n3S4ok805AS09xepYVSqjoOlkhVyhHU2sqrhHbzMtN+USNDwMlWUPotgxCar5kWiS11Xtw6akNQ
 yoDPJEdf8LccXdkZx2w==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2db4ca cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=nTuHtPsobGp8i-V5w_0A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: g7oeJZMzjccQgFBCC0hcLg39LajSjSvw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250000

The regulator core reads the current voltage a few times for every
change, to apply the max step limit and to compute the ramp delay. Each
read of a SAW leader is a pair of SPMI accesses, about 20 us each, and
together they cost about 150 us of a VDD_APCC change on MSM8996, more
than the SAW writes themselves.

Only this driver changes the voltage of a SAW leader, so return the
selector it last programmed and read the PMIC only until the first change,
as the vendor SPM regulator does. A change that times out leaves the
PMIC at an unknown level, so it goes back to reading the PMIC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom_spmi-regulator.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
index 7df44388750b..ce0886890da0 100644
--- a/drivers/regulator/qcom_spmi-regulator.c
+++ b/drivers/regulator/qcom_spmi-regulator.c
@@ -419,6 +419,7 @@ struct spmi_regulator {
 	int					hpm_min_load;
 	int					slew_rate;
 	ktime_t					vs_enable_time;
+	int					saw_selector;
 	u16					base;
 	struct list_head			node;
 };
@@ -1416,9 +1417,21 @@ spmi_regulator_saw_set_voltage(struct regulator_dev *rdev, unsigned selector)
 	ret = spmi_saw_set_vdd(voltage_sel);
 	local_irq_restore(flags);
 
+	vreg->saw_selector = ret ? -1 : selector;
+
 	return ret;
 }
 
+static int spmi_regulator_saw_get_voltage(struct regulator_dev *rdev)
+{
+	struct spmi_regulator *vreg = rdev_get_drvdata(rdev);
+
+	if (vreg->saw_selector < 0)
+		return spmi_regulator_common_get_voltage(rdev);
+
+	return vreg->saw_selector;
+}
+
 static struct regulator_ops spmi_saw_ops = {};
 
 static const struct regulator_ops spmi_smps_ops = {
@@ -2598,7 +2611,10 @@ static int qcom_spmi_regulator_probe(struct platform_device *pdev)
 				spmi_saw_ops = *(vreg->desc.ops);
 				spmi_saw_ops.set_voltage_sel =
 					spmi_regulator_saw_set_voltage;
+				spmi_saw_ops.get_voltage_sel =
+					spmi_regulator_saw_get_voltage;
 				vreg->desc.ops = &spmi_saw_ops;
+				vreg->saw_selector = -1;
 			}
 			of_node_put(reg_node);
 		}

-- 
2.47.3

