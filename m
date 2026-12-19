Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678855;
	b=Uh8ZsextffmqFqV4McStDAWhl0vjFXQNdFFMWBwtNqFUtH143McWWryuIfRRee+Z2JLg
	 S+zaWtOB9lk46bSy6L+lks9n60kxW/zG3riitqQFVbr4l8tZCbmD1mVuIHUJ4gXP8sduE
	 BdineHFk3j3q0JDCCEu63eF9iF6EJhlckZ+pdGGWNITHiFC6aSMh+5Hhd/MWX6+HWAQCM
	 T69vqZzgWK6N1JeW+mPP65PTNnIP49n9zxc9n1RrsXsLsKEIu8JyMTXgLIzilMMB4OmwZ
	 /TmhtK7ojY896Jd/AepafvDPlyx35V7AojfbAzpQjGysPRjUNKfVjJknnGlDtP9sraw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=;
	b=kBgbU468W4cOO5cgVgPyIbnyEKkB5WgGYXmck35CsdkbCajV1+2yP9NSYAB69rGuKnMz
	 q5McHDo0LuWF7YfBOGubIZJyPF62RvVxo2a1pfToTWoRyJML7gPS7Oqts+kDvIcjtbkHY
	 Hfd31l6sJL/HlLl32jQ2ij6EliC2QJN2Wq5Mw4VsZzQrIIPtXrJLxUZ1POVVrEcaM4XcM
	 GEj/ECQNokRuB8vXt8qwa9q375ZD3hRuvKt3Qw5Uug6cEMb4FVReDWZk5LbXjLOzopBBu
	 6iDdxyT+pmCxpoIDdnWxiGg8xQ/FgrSEYZEN403ANBN/lQTFtNkpDVPQQ68LfqvKz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iYi4LqxU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9K2WGLc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CBD606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4CBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iYi4LqxU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g9K2WGLc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uJ1m956420
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=; b=iYi4LqxUc2UaQAOO
	o0Dw7Bxb09/rz+J73Y+/kVOeHoDY1RJxCLd8do7URUr72sorltJYCk53E80VDRnl
	tlPxxFTTcTrXi9nEZ6WSnSmpSqc710iZkT5kqb2dvYTP3qTEYXRb9zTBeZzdMLdq
	f20GNBxLVNi1KpuFEEGLQntsdtXX6ktB4dwULG0C73VQdYuZBb0G3z7ANjvESink
	0QHI4VW5ib+ClJk1owbL11e/keN9EJ1tNMgJ+zhgYMh21IYozLfgtwVH0fbfXxwp
	vYQP0Ysfumg7UBGuf4hExZcPt9mHhR5JQ9oKP03f+qPASzoyMQGP2zuG1aA7VrBP
	YSea3Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrwab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso441567185a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678853; x=1798283653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=;
        b=g9K2WGLczR8HoFkDzG3NMvzEwDxpoKyEF0O3eLiRDSqhlYgPBboJ70H5m4kflmab57
         CwEdhgqQf5hfq6bK/pPnChuDgUCTymtPtyb5YGfdF/XpNuGZuFG7ab7ko6key8A8qQ3h
         iUzZcwDmDIqG0A21unr68KefRALkPP0Zx+7kjYjyQHeK3N4juz8H6acNSSxnYIBTbZN7
         yAFCT4UwQtvmQDW/bI7yO5g8HPQe46nk4GJkoob7RgOksroV80U72lRch4qUw+ZXAnmo
         1vAbU3lR2QKje0ERoP3ubHMlDIHO+p+H2a5Je7K1sDsNnuJk1YJRSVD3M4qikGbuOmNG
         dWeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678853; x=1798283653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CeLc7Ar7Bj6P1m6iz1BoTYLy1VQC1B2+i6qRcbmopMU=;
        b=cSSXcJ3NftpjcxfqwGWxUTkONek9o+kC6QQKaiRiXDqgs8Kf2pH5MC0xkMtc8Kuxjw
         3db+Ae4aPy4goyHS8ZhSL7dfialLjDvFSfmO2s18rDOrr+69HWvdPzkvzC2vxOxJRCDF
         3k+R2PkT9qScLI8vdjPlqbXhBtkNPqijqcVX+VwS2Hq6VUjhF7uBnZcGwEcRkb6UWTam
         fJJjemBubQzztc9/Ho0ipkfCxYF2PQs5Z01WUC+ZmPIC6ocq5CPYdBx9RFPh+D251vwz
         NyPhMnYj9MSzV90ic3RegFjx/E9T92Pm3sHVtye5x2ZM1pnY70eaCe+pDVVJXndiaePB
         EI5Q==
X-Gm-Message-State: AB4q+uHRxBZDYaRufqDCetr02qfe6Eg10aRZ223HaEQ9JK+/0Bqsg8K9
	JkbqEl+8FaG9k+O8r6yRXeTNT3wfyskCt8aHpMUUJ+igVlMn7r3yTQDhfOSI0X0S/iJqrHoEoNS
	7M3IYhtSaWW1E3j/u0f0VjPZ2USiWhoZvu7FiTEfd6QPVqBFTlaOhjFSrJCADcGFS1laS
X-Gm-Gg: AZFdTZdEQx7wucnkJyVPbeagQ83vnru0cM1WXhpcPmn6BAz4i9qGwNacc3nAFWRL3dA
	gl16LKdzuAxTCv8cJhbRZMo+eL1CL6gFnlw3kE9h3TOOj25TblQKDfhTmYcY2XayAkzPdluluVx
	L8i6eal0ZenyGHy5+6Y19RWUI0V+wMluREhQb31gbW2QykJsxHq81OH6qQpCCo+UgoY2WY58w5K
	iuw77IcCXRYGKgt0E4kWGTzhVHRgWNk5U6TneAZoiAPZa2Buo7ivRKji1Q6lagcxYdv13lMDko6
	a5hguOJxyG9m3Fw3UujiYDx9kBH6iT9jiqGm3ztIhHiZdnfMr1YGhmobIOH/ZjNwHxF+x8OqcN9
	LIeSZ/Rxgf+GIG74Cpyx8HsBnxyQ24AgUG9SkC/W9UJnSUc+/O3r4AgSYoe1+P/ocZIDUe1JgW6
	buvuYgwkI1KeGNLBLGKvEGF2fmAwQS3Hjx2HlmXkQRQ1SPCaR9QBPVEq0+rAOulTB0mZaCX++e
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr156348985a.35.1797678853060;
        Sat, 19 Dec 2026 03:14:13 -0800 (PST)
X-Received: by 2002:a05:620a:2412:20b0:947:920d:662d with SMTP id af79cd13be357-951dcdf26abmr156345485a.35.1797678852416;
        Sat, 19 Dec 2026 03:14:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:58 +0200
Subject: [PATCH v2 3/9] media: venus: lower the subcore clocks before the
 core clock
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
Message-Id: <20261219-fix-8996-venus-v2-3-ad8a4f82ac14@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2503;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=6Pl/6of4d9qn8t8tQGWT7unuhxCYm3WbXQ/eFq1hxjI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb2NwyPwooERfmllCRMhxVOFW4LMiGWXrtkH
 75u/Ar3ezeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9gAKCRCLPIo+Aiko
 1X/GB/96qNk1D/9bpxJmSgQ60fHg5v3psAohf0LzpW17D7xPuyBsDABUufuJkw9KrI06uYaF3Lz
 pdpfYzulsXca7c59y2ryaPC2ftEfa9zAapdPjDKLGI+tomms83ol9Mt4aEekCzplsbE3o2fKfKW
 aMGddDrHEfI5rDxsEhcAM2G3PeoF8nPI2Dky3JNdGrSL078Y90bFpAi2N8qIEY3oUlOWptvYuLo
 /zBctwYklGtD34CwAuG4+sqBgDnJXdQnIMZKNDZ4tx/cXVFxE5akYMA/4ry/1gmCd1xA5xNrGIL
 dAP9JVOo2IJEPeYvwrji/N7N4wvibI4xDkBdLkzAJ6+KeZ2v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: yzmZ9M0zixVRw1-z4_6Oz6_tb_exG8je
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7JXxCJ0bLnZT
 5xuxpI5euNYHTtVvPqyUvux1HR8FQTd3Yc2xr7unOPp1tdFBfrXqu48irrXs+qjHJQLagLJhkx3
 k5IjAz9csGYBY3ft6y7xcEr42zah8YA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX8cVKvNjtPyyF
 69nEVdSV01dqyXXYmPqyQDvm9lgTdgo4XO/8Al4crWgvpN3+Bt5hw1n2KlOndn0/rC78k7+NB1K
 88xBvuWHP4lb876YOOXiqbDUtCMSrtZgBltUvSwlrbY3b9maw96MGhEfAU99svYAWixB+LAAuzy
 1YIXScw293ZcseIOirq6Y7Hhyny6kdQXkdZ2i5JtTXZ9xUxI5NFsU1XvGp7lJ3/cfO+e6qYyVP2
 d4RrIxtPcMX3fResZppqxPLsVXgqTJUNGEWUALiS9CCVIrIDUH6cdiqUFKd8aKyTfIbz6UHQmuf
 YlEMc+me35XdZkOs9eyAxDFq4YQP2ehFPFJQmBUkBEYekeIeTCG3Oed7214bQEOgr1CDV3W0Rgb
 uwp0ZFunFGSLO+jJRvO5BRiqEIkPBBRjND4204+JO3TBrSWuMhrVS0GmvScNK9DEn+SmO+86LHv
 wMPJdmb5UMZIRnCNVDg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b266705 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=uXWoGWM9bObQGPtvdGQA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: yzmZ9M0zixVRw1-z4_6Oz6_tb_exG8je
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On MSM8996 the two video subcore clocks are generated by RCGs of their
own and run at the same rate as the venus core clock. core_clks_set_rate()
sets the core clock through dev_pm_opp_set_rate() first and the subcore
clocks afterwards. Once the core clock rate also selects a CX corner
through the OPP table, scaling down drops the corner before the subcores
are slowed down, leaving them at the old rate on a voltage meant for the
new one until their clk_set_rate() calls complete.

When lowering the rate, set the subcore clocks first and the core clock,
together with its corner, last. When raising it, keep the current order,
so that the corner goes up before any clock speeds up.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/pm_helpers.c | 29 ++++++++++++++++----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..e1a2e8e24428 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -87,34 +87,41 @@ static void core_clks_disable(struct venus_core *core)
 		clk_disable_unprepare(core->clks[i]);
 }
 
-static int core_clks_set_rate(struct venus_core *core, unsigned long freq)
+static int vcodec_clks_set_rate(struct venus_core *core, unsigned long freq)
 {
 	const struct venus_resources *res = core->res;
 	int ret, i;
 
-	ret = dev_pm_opp_set_rate(core->dev, freq);
-	if (ret)
-		return ret;
-
-	if (!res->vcodec_clks_num)
-		goto set_rates;
-
 	for (i = 0; i < res->vcodec_clks_num; i++) {
 		ret = clk_set_rate(core->vcodec_clks[i], freq);
 		if (ret)
 			return ret;
 	}
 
-set_rates:
 	ret = clk_set_rate(core->vcodec0_clks[0], freq);
 	if (ret)
 		return ret;
 
-	ret = clk_set_rate(core->vcodec1_clks[0], freq);
+	return clk_set_rate(core->vcodec1_clks[0], freq);
+}
+
+static int core_clks_set_rate(struct venus_core *core, unsigned long freq)
+{
+	int ret;
+
+	if (freq < clk_get_rate(core->clks[0])) {
+		ret = vcodec_clks_set_rate(core, freq);
+		if (ret)
+			return ret;
+
+		return dev_pm_opp_set_rate(core->dev, freq);
+	}
+
+	ret = dev_pm_opp_set_rate(core->dev, freq);
 	if (ret)
 		return ret;
 
-	return 0;
+	return vcodec_clks_set_rate(core, freq);
 }
 
 static int vcodec_clks_get(struct venus_core *core, struct device *dev,

-- 
2.47.3

