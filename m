Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678858;
	b=bke1w/ncmT2IQfI228918kmHSCAvliRWcFIOgfEKjD0xAVZ9wYt+wHoKpFqY6vy8SH3w
	 sFaDtiZMI2rOjwtY3cvmCHF0mElEfsPe6x9KPVzllswkB23msNbRMmxNmqbRP0yndmmkj
	 Qbs2DPRlBpXqK1trt7iM3Wxqz3t7HMYlFmcqy0KnQ3zvaNquf6zZctdt1bqIr2bxQkgVk
	 EFN0ULyTaW8W1V6QvVeEvvyhtM7HUVd3IcVTpoKEVF7Vyp6N12jnNdkV/v9/13SRScfNG
	 lHpT6EIS0PVDetcguhA3xUs1HgP8PVPu4+/SJHwNPInR3QANH8VqyMn6ZWJQlDSQHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=;
	b=tTAwOO1iJ5l7NCBpvF+C+zcFsX7DQGPTr+faGvslTpyAQUp80yYIjFItas24PZJ2pE3T
	 M/MgIxZ3iT7/7nPjrh5140u3c8DeKOtodl23+nUzLvycEuJGBmNkZyFYoMr/3P43Ew4qq
	 PD1Q7DTa9SMeF1S7gkZlqve6QcMUxtWIE7XdnuQU+TVCULlv0kza4B2YSb47NXes5tn75
	 sZy9yGM0Oz4SCsFZ5K7Hg1fPAebrinjNYohkv74BUlke15KoHUSD7IemXLbUEiA9vc9m5
	 SYHuAKiIHfJ6FCA6ulBuKOi1Mm9s0Sx/PrKMwBZuBDPXHW+gLvT8GiZKuCLO2o9ZpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EDqAVhTy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sw1xjQDa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976FB606A69A
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976FB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EDqAVhTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sw1xjQDa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tpEa1804664
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=; b=EDqAVhTyzdiZ/fxx
	XKd817zwm6eLIoWw9RB7f3C/OJYmVrajOUNIv0lYedcrAmb6G63OBRfEiMXZMsVS
	9UOQ2nJwkIhfT7N6O8DhVtabO27I8rG0Ht4DbFhQ9uFH6VPBwT0iAezXPHcLP/Lv
	3I2adEF8XSw+GZ/PACMBtPpQZUfVBA2npwWaenuotv1v+IJbsuii2O6i/9L2DZWx
	Hh+GGnF1/hAPPFPv3uwIs8CYjjcH4Lgl1rrBjfl2hugK9AcSJ8Z7dvzbyeQd5K1h
	KT/kzE4lTOPNhXMCOaL8hr5Xe4v0Le5mC7SxxY+xC17k2Y6FUzW8h4JwhW4LcwRq
	6vd7NA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ugsps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:16 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so511850585a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678856; x=1798283656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=;
        b=Sw1xjQDaDT4a446cxxVzMKId2i+UMEqHeP/Hac3zHL6iDmjlP4NW7ge0QyhHxjlMXg
         SN/tRiFYwIZ3hBTTCYhLj4RV+4cWfstoFuz2IcSGS1iJ2IuwU2/d1UTDlOciyibggfo4
         ajs+J3px3v8q7SIteT6bxEhVt4jQwKVbu2mRaP9RvS1ht7Vv5cZGCuFSyqU/3cj8bD0h
         j9mUlCK3YgZIr2/2oKKqydR0MOL9alGon0Z4mQIrx1AUD8CaSciKaloqSL+0k/PzXafe
         304jJre9/7jcf7nZ8s5Jjc7p7I+up+DtC4ah9OfqAXLpfPKZrWENUfSfEG8RzjrUrIBR
         8y2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678856; x=1798283656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WwSLIJlc01Z/L3Ejzp+RkEUWTLYGu+mfKFQR/VMu1hI=;
        b=NpgI5P6Zy6T0hXBoBn4uqiiaSiEJ3PMoRKNbch4aAZEOXu13Q5D/GZ/bbm3Nq8/REX
         zmXfRo9V7eI+jZI6Tzo7k5VJtOUWq5GMPlafMiPvdawVx2U2LNNrrhu1/A9KlLmaFlAN
         Z5Fn0O2zF6JHT0GoNDrFS/y6qsFl6BmBAkDgvOcW8j9iCwcU197KbESVQazoab29/+t5
         t9+YrXVPqh8KuX1gf+weiS7ImKFGprxafjzQWPdr4OM4zws/Iv7JT5wN0x27osi7z8TT
         mZFp6Qs9y71frwHMbfwj3sF0pOFtLk+8c2y5izQztaU+tNrrsmSB4fi9DK0eDSxwG3vC
         b59Q==
X-Gm-Message-State: AB4q+uGATKDhZ1twWf2AMmpLeM+wOpy7L4XMTMwwtSk6ON4MxVVKX9r6
	D1/pcXZVfqllwMKbxPlwcEMSVjKrSBj43plFl3h8rqGDueI2lnM1jOkLVE9Os+/kuVSfmPcur9M
	PO22A6q+AO4hCdjeLXogfiSrpI6l1/jBgwYblKPN19KegMPqIhYfsJfBblT/eMv/bq2lY
X-Gm-Gg: AZFdTZepvSvg3V1hSOWfDI1j6bWwgGbHHOjJTudJnHHnD6CGwQZhMYAwjVICMa6Pp32
	C9OQiHkOyY6oCEmOjV9s3tfEg1hrvNhmTWj0XvBC8n7Jqr8Z2uu2N/zOHsk+kPXn82TzHQ9R5rQ
	fEDQOS0MWMasPZc2XeR6hIgybsjife+Hjwz/qDlVIJ5wc/w/Js7OCBwcAwOSTcC96xK6pIJXdhV
	77BrlIL3hTiNCEvUD+1du2Asz27PjJ4WOKb99aoEmLcffRFSEHiVdxOf3It8tjszwDPqIx0d7cD
	OTWztBQkYjhiE8N47TncrrFTicJMfd24iw4wRnHachp1+gnVqyUeGlKPoEt7Z6KvTxL8rOLXHum
	/v7Ef75bIpalUMJnX2IHNZvTfZQd+ohrZRd4h6+uzrPV4pWP05z3RE7hRmATmsZmwH6w/rd8I9v
	huwUlx/fEZOYplmr0tac0i5PbY/1mLHGzsbWJpT34+7+kP3TgIw4ShB0oCIpwdrjD3XTTYtlbS
X-Received: by 2002:a05:620a:5391:20b0:94c:9152:66c2 with SMTP id af79cd13be357-951de76c26cmr158353885a.57.1797678855946;
        Sat, 19 Dec 2026 03:14:15 -0800 (PST)
X-Received: by 2002:a05:620a:5391:20b0:94c:9152:66c2 with SMTP id af79cd13be357-951de76c26cmr158351485a.57.1797678855436;
        Sat, 19 Dec 2026 03:14:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:59 +0200
Subject: [PATCH v2 4/9] media: venus: vote the CX corner from the venus OPP
 table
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
Message-Id: <20261219-fix-8996-venus-v2-4-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1737;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=S2EtABjghNjZjUYlz2aHsmMDXKi8D5YfnXnZvRUrXXU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb3z+GuBH7BN/vnWzoURmf5yrxgxPW2lO8tk
 Uft/6kSB/6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9wAKCRCLPIo+Aiko
 1XekB/97oVoFeaihzF2x5pplj+y5akujBnY8U2wyopLGfERzuUnz6PXVF7I6nDk2jXkvXdVtnQA
 T45ChFWaK8N8Gapsc/FPsUkO+SGH2EKtX1u/4JdSeF9DSRPFXoFqx3ODmZTytZ6dl/OPxP/VZSH
 kbX9YPq/3cTX8z4aeL7sP3BmurfLVJ1epMsZommvhjN7ehtn4SH4m8PFIAlx5FF9fpa1ZI2R93+
 1cbqg4yVgVO/0ZcJ3PfNC4NOQOzkzBj7BwVYxKEsa12uUJCythVpSBagbrMh0laVhT+9HLw8ub2
 clrh+EI6Jj0SmKOmDO6tNMP+VZ/PTMfI0D6NPQ93K9lz0aWv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6fK4BT45MTd0
 lDtt9ZT3njSkQBfAP+udFaWoa4PmzVx/1c3y8Mr8tiP2IO/Jj67BeTl14hTmyvhn29ZiGItrDj7
 yEs7D8/LNnzSbNcgKX26yEOfXM4fpZhnhl6AOY+XsUorACC6vj1k5DR0N8U4y6FdWj4xFekIPsq
 8z8YAFIFTwmcpIjrwsHgiD5QubxyjJ++05bViWfpbbQC3KcCkxpT6Xw+D8DQQ/kxO2gYwQQC7Ce
 VXGcxDVPjTqFOlmwU0TgjbgIAOsKyge1UacbQiyiWonH1liIk4+1HFV6oxVr5WX1XGTpf7XmmiB
 b6NstL6ucPxFVjm4oJs/gk0l7UiTpX3WvYXCE0GF1f1r7GJze3Kt25hCSxpwOaAJW0syLPvQMpj
 DSMJKYKbosbErKCWkd6KWiY0mYsmcPxxS2M+HY7jSLbhUt2lfIVqbPjsmZIihsvHpnP4JDlSvZd
 W+x1IQoG6vfAJYeIQfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX3IzvhcZKBLuc
 eqC9fylYYh5I4tVGD8+fQVzodwWZzzbgwc0EuJ/su4UQAIbjQLCrbMSt57L/tn6FgWa0CdCkem2
 +RulR28XUEHWkhjenNelOx9LHZMnxs0=
X-Proofpoint-ORIG-GUID: ncnJyTASrpLmCJ8n4QJ0aNOmQj-nbQtD
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b266708 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OD9OQa2TYl_rHOvSf8EA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: ncnJyTASrpLmCJ8n4QJ0aNOmQj-nbQtD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

MSM8996 casts no voltage-corner vote at all.  core_get_v1() only calls
devm_pm_opp_set_clkname(), so the OPP table stays empty and
dev_pm_opp_set_rate() degrades to a plain clk_set_rate(): the venus core
clock is taken up to 520 MHz for 4K without anything asking for the
corner that rate needs, and every genpd in the chain reports a
performance state of 0.

Consume an operating-points-v2 table in core_get_v1() so the OPP core can
translate the requested core clock rate into a performance state.  With
the MMSS clock controller made a consumer of the CX rail in the device
tree, gdsc_register() turns its top-level GDSCs into subdomains of CX, and
a performance state requested on the venus device propagates
VENUS_GDSC -> MMAGIC_VIDEO_GDSC -> CX.  This matches downstream, which
votes CX (pm8994_s1) for the whole MMSS clock tree and never votes MX from
MMSS at all.

-ENODEV is tolerated so that platforms without an OPP table in the device
tree keep working unchanged.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e1a2e8e24428..d50426b58072 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -350,6 +350,10 @@ static int core_get_v1(struct venus_core *core)
 	if (ret)
 		return ret;
 
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret && ret != -ENODEV)
+		return ret;
+
 	if (!res->vcodec_pmdomains)
 		return 0;
 

-- 
2.47.3

