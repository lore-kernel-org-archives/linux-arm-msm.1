Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210901;
	b=nO27ufGRbi15614YDEHg0o04PcsCSQjNkiFoJQvRBtpAtN8/RhIcHz6tnJF2vOZDXp56
	 sAAP3w4Hi8QUL77Z9E/WWsQZzukSh57dg+yop1/8jAE+VNhx8JRhe3h6i2h121oV4odmc
	 KKysW7bbrDoSTRrVgXm8bAaS/ymkGIaApyBJApp0EGjoebGorgNq0uUpOxaMmm0/ThU2X
	 fIhLs94oV0Us13U7D0IeumGuPLfRoLOSAheyS6hq/Guqz3pgt9z8ZwM7FhMgZCV9aVOXf
	 jueKi65UFAkLpCghYN5S5yfDSbmQqiqvHB1Doq/z4MrnQkfd7vJ4QdpmAIFRVnXwriw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
	b=Cs7zwKW/RdQ79OkZNXIXi86SgUv5aILXBEHSWYLOqQ4XGevBY2EaOrGJAsrw9WHShUN2
	 LMHej7j2syRA831ScMnIPsojRQw3M1B3Ka2AQT5oneryspruUNn4+58xfxEj7i3Xfqxz9
	 heXJ6XPU9tiPS+vzG5eqsVXpA/vK6/QQkVSXHsP/0clmuP+eGtJn6wO9XR9wndi38QGnJ
	 dZWS52Pqomr+DseWd2lgX4DZkHhzxvEThncQ6vebUAuuILRaxVyM92PkRLJW6Py6/rVj3
	 y6DwHovnZmuUetsi1fnJhDsTmOmvsJzUg2FOcvKGVQOrMG6Vv8uPPXWyERoiMo9iPvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HB6dluvU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUqVxZ5J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A73B60A260C
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A73B60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HB6dluvU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUqVxZ5J
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BEO9R672553
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=; b=HB6dluvUFHy3sj6d
	qfvi+YvORm3UfeEVc1V06h0CqcZeSccaSji8u3QCwmpMFr2IJAPq+B5HZf2hjVWw
	XY+El4tB4yTCoWl/SifWvr7TNEYrSxcIse1Ig0/8EWgn3dPVYwxAHFAu4G5Alrce
	Gvhs53Bk2yPYHNxFsuj0TqleOapjxn1jPNwBubqjluKmD1sdCq1JSQX8/BPdwbZa
	derzaH879pquJvVcWVwZKwppNhWVyMtMbUn2JO103t87Ua9q9asdf8xtaPxWu1ZA
	4dfIUTth7hrcW4VYZETRDbYSTL7fqQTUeu8HXupG3hUx381hCbIZ5kuTuCG6i1LP
	PqvKQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm3atg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:28:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2005ce21so1987660985a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210899; x=1796815699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
        b=ZUqVxZ5J3Rdhmt8J+qBL3OB8lQ4PgGp9rvjVZW+6nZfM8d7HRK1azo1Jn7doTHJyjm
         1KCdBqjT3LJaqgvOfZCUimSe6NvIxdDw8nKqkHKZGrywn/rIMZvyW2EGW8jA4dX3E5jR
         B6bslrxYY/u7/BHBmy218mJmz7nsLwC0DlKzdw1fQItuqhalYYp/UWsz+mFfylkqIbxJ
         Aq0f3q8jzrjx8/bJvq+i9I2+9/G5d++IwWzt4VdiOXfFt8NCbl/Dtn6F0XWIb2jBXe6A
         wyYdd7hZSvfLer2jEg/7S3Xu0tJcRb0NgUYI7/dFXBdCCh8EIhmHHtrRJfI1pidW0fJl
         j9Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210899; x=1796815699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVV5O9YBnVVuHR3B0gxUEIImdUBLNY8Dy7jIGn9hhjQ=;
        b=saGjZx2DKBlBqvPcEZYka3lSeyAqXCqTr88+ko7wj8RlJYrhifqnxFlraGI4PO4goA
         yhCHfPNFYuUW8W9/tKQRp9MiEBBYkPEiNkpLJk3XQCd9QGjV41ObRz477dymJu3YIopC
         X0magSJulnav0HelwePKavgptARB8943KND15/bP8gVNFmFtQq07EoiSOYjezo1kKbll
         gGe2UkfnGDngyJ3G1bcsRD4d80VAtvp3mon0we+C5TD6YXj8CWDJXYQhBNcARqMhz0Ea
         +p4Pfv6I9huKGeROaJYrhePzX8pl8P44zRY11Xl3rZcj5pMSq+hlGzcg5Ju0IC51Gn4N
         i/6g==
X-Gm-Message-State: APuU4Z/7sBnPfvMg3ZujwWtF1jEBliHjd+vqd93ABRnvsstaLndfhWJO
	TbapHu6Ir99REyBmH6SeT2DOkv3rGWZVd3mcidPj8pQU9rdqOwV+OFMrdrVEpmxgAXinit+JWew
	r181GWGA+sJtFkuYoK78iHE3PkE8OqpnfwB1UUVkl1B8YeCz/AWODbZP71eKmm5/4icWR
X-Gm-Gg: AZFdTZewdN/gYfI8sXi6ZtWu5vLU41Gyipw1Lx4M8avVZjooPAAP2cWh7ThwOx2pa/U
	xKa8T51GYkjxMKXzJTOY2AZIiKIihp7MYiIkuyg8qZdgoPxFvC92Jui1FnYeFCHccv4YUAsCpda
	N611ZOIoVaNx4a/btc+WcN9eFZWGZRyH02czXfGDj2a0cOASVnEGDRFvncRkzbkmG9y5pBRqfQM
	nml2E4SqyYMAk7t+AjzpfMrvHGJFilec8jfx5Yr+Y6W0DRaYvmqDuFN174MNH9SULY2q4SlvOKD
	zcKXQun4ubeEV9bNNgW6h0LpBGf6P9lAa06+EdfqBx4p47GmUZShDN0N13S8hGvutSrsk6YQswr
	Vq3A0jp2Y4eYoW1B3rjiiG81mPSLcfxPsPzcBTMYA+e49CFIxdUIpXG2St+5WaUKbw96rDseU3R
	TToV+s4XsgONDcILiH5v3aFK5TKHnGKsl/68jKNIonfPQMdMFsF+DEpcIWtftr2f4=
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7338170785a.4.1796210899540;
        Wed, 02 Dec 2026 03:28:19 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7338166485a.4.1796210899079;
        Wed, 02 Dec 2026 03:28:19 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1110719355e9.8.2026.12.02.03.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:28:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:28:08 +0100
Subject: [PATCH v2 6/6] clk: qcom: rpmh: add RPMh clocks for Seca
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
Message-Id: <20261202-seca-clocks-v2-6-31319fd8ccb7@oss.qualcomm.com>
References: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1283;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ktpfVOaZx90cx6/1ZSp0PnGrGIutSV3sNnVkWmfb/ZY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEADFdUj4BGH4W3PDoVg5GpvnZgHEyo6SyySyg
 Mf13wa5TMqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAAxQAKCRAFnS7L/zaE
 w+rGD/9z1SkBSe3UDDqnGL8MkeMFwy5uxWeaCHWvEy1qqPK6aiYlI9ooENkeEUudhs/DY5i7FRl
 jbi9Qsk1hRjW8RqU/VDjUc60bwHX5FKwzUpkmxwJNyQBqBjz18Zu+iRWcb0KeeE3qhM4XravwCA
 yywxlIUZMvfhfxv8OcTf5OQ8eP+QYjWW5TA2uU5f/cDsxWmvsPOs8C/1EH6f89WGI3xdL73UbMU
 AzLKb2KeqguWSjDvNiubFWyEJBvdTOE9gBJU0ET9rfyva3QIFikFLNV6GTgfLcfK3oW4fVmGaG+
 kXe+CDjhmBzH5x0BYv9PR3IOxfvw/aznN/J3Sr24oPcgTqiv93HMiYO6AN8FFwlgLg7z0xfgmUn
 ULT7UVrYwm+IdWNiCFKn6Hvxx5oWMMaHG+vtP1OO+GtyCCJmh8QG9FaYYBu8iU4bOk1D9xS7s5Z
 9PjVEsgrESdbqe0fTd8ohrWb5zlBygLWXdNgXXNuwYhnmjyoIFUYF2FNck2uonR9rcRlKe19SA1
 55ZJxyOM66ddhy05IrPhJu/rksAlhXH3Y/rVqGj5NeCw94SwhUtbpBIws/RPtvd2rniG6o8qi99
 4L6Nk2sBROTUyBbGaZ303EBGuWlvKBK7kBOlgpZSBEFVb+z7sciaoH+2BI4EEjKSx8zbJXgk1UH
 O4FnWL6tFPHMboA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXyr6yhcXsMWNn
 ziW7cXxFMNQduSlmId8pnY1v+FWLdeImLIYSfI87DzP1zUiU+jr/xsvZDP1q95Fsz2U4Wmoitco
 Ha1ef6vCJo+xF+Zi9S1RjfkPH96OBSQ=
X-Proofpoint-ORIG-GUID: ipcsn7GdBzoXhPxhqVYO48t2BYi_cypC
X-Proofpoint-GUID: ipcsn7GdBzoXhPxhqVYO48t2BYi_cypC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX3ve6c57cPdjW
 L+dxCNTVGIpLH23fZJOxosrsphPN0GoecynQXVicKh84PnWQTGspJ3H3Hh4YCrMvE2okexDGBOr
 bX6XsImHRFO2AGK1VasSVuyGkB0ZpX5f27G4Cw2QIsfMjaxuxP21fc/kyW6vgxUp0FJxrF/8JyE
 yr8wE68AUUFSJyWJhb8wmJwQfjWTVE4qVxPlaUkxNL8GRwPBxoeAv8dtIxcBgvIZp7Y9HQhL0gL
 +NhkFos1ImzaxCgP558oijAmBnLD4DI/0Mw4DqjAQNwuEYuFIr4YmZW0DzAfUbNNDGD6yEWsOU4
 cB758iTjw2p43bhqg8ugIcF1W9I0lP+iWtjNG1TDs2Q5gvC5XQLHB9l5pv7C/z+xGIuSe5Ljw8q
 zPQpUx5jgE3/0YGOEE9Ggt8FOyXNCj9pyfCAs4eqQPq+RDd2Vj2rwNdXn9EazQOoI4HJDR0EhoU
 ECFdbe/0M8oTbbx1c6g==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b1000d4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=V6RR-oeNsIA4BCxb7ZsA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

Add the RPMh clocks present on the Qualcomm Seca SoC. The clocks are the
same as on Nord so just reuse the existing structure.

Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-rpmh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/qcom/clk-rpmh.c b/drivers/clk/qcom/clk-rpmh.c
index 68640e5904a6484a37d48124f9d253d15c9602e7..75abd519f9e7a06da64cff5b13a5e8e890122ca3 100644
--- a/drivers/clk/qcom/clk-rpmh.c
+++ b/drivers/clk/qcom/clk-rpmh.c
@@ -1155,6 +1155,7 @@ static const struct of_device_id clk_rpmh_match_table[] = {
 	{ .compatible = "qcom,sdx55-rpmh-clk",  .data = &clk_rpmh_sdx55},
 	{ .compatible = "qcom,sdx65-rpmh-clk",  .data = &clk_rpmh_sdx65},
 	{ .compatible = "qcom,sdx75-rpmh-clk",  .data = &clk_rpmh_sdx75},
+	{ .compatible = "qcom,seca-rpmh-clk", .data = &clk_rpmh_nord},
 	{ .compatible = "qcom,sm4450-rpmh-clk", .data = &clk_rpmh_sm4450},
 	{ .compatible = "qcom,sm6350-rpmh-clk", .data = &clk_rpmh_sm6350},
 	{ .compatible = "qcom,sm7250-rpmh-clk", .data = &clk_rpmh_sm7250},

-- 
2.47.3

