Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324434;
	b=E2t7wO25W8RMwEc6UIEzoIOSRdesULDBxy1cCZCua+CG8VGzpBf3VKUIprrcWIMY55sc
	 /b1VfKISz7xiDTXxIirxjF0g5b91zu3oqvFrg5hvGf4by851d5qVOd3HSE2JGfTo886Nd
	 lrn9/hyLML0PXZe0FOX70CbszzVdmVQrmB3gtJCgw9DE02iEzWupHtoiiGebOu0s8xHR/
	 T989aBRvF9Jl2Ld4BMmQpUu7B9tfWj/mMSK+DOZN2kz+EyZEH/I6kWo4P5K2c6RP1spSL
	 gPdRup03wzJmJaoASRpGEf3qjRcXM5sDbUUVYBqw0+XV5URofOEqi1MDsdrE8AaYUVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
	b=gh3LHCsTL+Hgw8wwo0xSmCovvnxHGybOzA5l9O/AoINNut9TnShSkA37HaARj0c8lSDV
	 0jcde1AWVtLwSPfpLQBR3K1iAyk3ZFVZjmYW8iruJBVCA929m6RI1DQFqS1e97m3+l2QT
	 4T6mTN4LlDuydarn7UDK4Sek6zYTzJHcV4b1wWClohu//owV0J9cUmT8fJHtwzEBj1S2b
	 YNmmzGQHnixhpQqTgOQeCqsx3KdG02D51Lf/OBqjqFhRl8TF/4JLF2YPP/xTXkWoeJ8ay
	 gCaN/0pi86+AQpE+Cez73DI9ZkOwwrgniugM3kNNgCRDTXm7UAxp3EP2iew0U7M5r2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC7pK7H2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2rQ3eZx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C5F606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C5F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC7pK7H2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H2rQ3eZx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tmGC1465266
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:47:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=; b=aC7pK7H2Toy9xR4o
	TzMn6e0IidrfFIkw0LdslcNjYJmwU0mblimrvURwTpvXInxsrf/WC+LtgRH0Ovzc
	vjPUHRSp4nnyB6pQLNGNqw6UEANMgrReS7vLhL6iU4jfxujZOO/tlts6fjYBUiE0
	u2DyWM4Uu6DGZdSdHlgo5lg0iA8yei0EQFKvDj5Dr9cUq302lVy1UGUPkWFRPVr/
	Wt39HtsiPKR2myczHGGtgL2dqW/Yb7QoqqAXM7P3fLLHwXy9Ot7ReJ2jyv6XgjC9
	zi0NW5J8490n0VZ41FXqnzYHq+mtX4uPVsuQ15zR7znyk8O88mybWUlGrWDr4wpt
	poXHJQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40ueb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:47:13 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so7588331cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324432; x=1797929232; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
        b=H2rQ3eZxhiUZor8L0zMsM+zWGJkKiWV1RAXICIbToR2Hck2ffxrcT5lQtqDRg7nMEF
         WMq7SMeiHm2OnRjngFnXpeLE1mJ5ifJjwIswynLCv/0rwwslqgNBb4YAeXq4nxfOpEsh
         K4YPqDuBb9pTdu4/ufrKinRfvKjtCHHaTbMAromAAEjLU4XsnxkxVy1duVg5StdkflCB
         1KSNtX2qWgfrvyTZLu1L4Tb1+cvTUnJFT03a2X950pHem1M2o3pddN1V2Z/bEYY7RjpB
         3UXKC/0d+lH6EAfi65KGL8xWlVxWfrRBG2osj0Ykxxj1S8RuhJ3WUM322JSb1jd3VESd
         Qz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324432; x=1797929232;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zA3i/H/W3E+HNfEo+oeIsVNfe7NO7/xRgDuRxHOODN0=;
        b=K2tHCgBtG9um9Ib/jLB6F4YdDsWrwfsI3KDdcbPw9rk8SH363admgifn3q7qpCZr+k
         zDjcKWVFgJyykDirMNvRLRSglGa9dJTwZcn9fsGFiePC9ci2f4Oqm2SA3DTTbfyg6kgG
         wmTo62UnB7UQ3/SGbeNEdzYsqsj6TQ4orsnynVaZQLnaMJZzP6pL7ZxhJVMrLST9SE/F
         6BFR9ZfWjteIxpUNwrbhiyF+6brDGeOZanYiya+MLCpRrxzOPNyMPBGQFXEtXGUyqK2q
         kw1y3Vu03Y75zceq1FnRw8hf3iun8WK8N566WyjGrJkgjjb5Awr2JEiPigHw3iN8Wu3V
         j+GQ==
X-Gm-Message-State: APuU4Z/s+KCJ+MSfRQNZfbiVwFhcR/DTxPDgr+YXGPRUGNqHSgoK0d42
	ZwwnnqEgkv/DaZ1ymvhjKWExVa1qCDwuP/pnlHzhM4qEdyWHkIPo9ixHOsSqKD4gVCgmyKKhtuX
	fx9HHZ2xQe1UuiMB7KlxZWihNlgfjPrNI9s+grQ6Nb/iGJbwcqhpeWLn6UG0qbOxk+Z5TRVnD4W
	87
X-Gm-Gg: AZFdTZcoGoV8reUZOnp7SyyyIYDwj63Wxk4FW9P+Kt+4euEE2PbPadZchdR3k2B9yC1
	jD0s9Ub3hgZllMz1DGLmOKk9TJ5NxVv+pGf0c+rJ8+7bwAqX61sqTFGoIpA/YvKOVRJ1AhKHOP7
	Ytu6BFm/nRanMhk9Y1e1RbDd7DrdSTQhJEsrzVodPLjvRLvBSZ5qfeQexDz8RI6qjnf4Jjphud6
	fPhkKXUHHWmSydSWltp00u+P8lVFV/N0ew+XjTOx9NYX0aFowlYBAf+3A7iNp+lbn44LW3TM7us
	kHas4Ge4AOD449bit0yPb4nOZv5V2v460SiPXqUmwHwrJ3KQwQtt/vW5XBU3mv8iJLeerLAFu62
	A9MKpWZgcRSU27bQJk81dzLbbSjrlw/c+ThavIauMQ0mXyWrSp50u2myWcUBziE4iigoo49Bu+s
	XoFfXI9lMjkrf/CtmNfQ5l49o5nn8y4/mJGolj4FsLxErLDU5rIt6I/2R5khKNe33cvPVMxy61S
	w==
X-Received: by 2002:a05:622a:ea05:10b0:54d:5481:17ec with SMTP id d75a77b69052e-5602fdec50emr21521691cf.49.1797324431988;
        Tue, 15 Dec 2026 00:47:11 -0800 (PST)
X-Received: by 2002:a05:622a:ea05:10b0:54d:5481:17ec with SMTP id d75a77b69052e-5602fdec50emr21521461cf.49.1797324431512;
        Tue, 15 Dec 2026 00:47:11 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:10 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:47:00 +0100
Subject: [PATCH 2/2] clk: qcom: tcsrcc-seca: rename the compatible to
 qcom,seca-tcsrcc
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
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-2-a2106e51f378@oss.qualcomm.com>
References: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
In-Reply-To: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=965;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=AaiapD5Jjsqg7fz0hY8qT/2anP5xSs4Hb2q5Zy1XiWA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6KIUpqYTvMmxxrfFculGffcEQ59ReBT0Ns2
 YhrqIamm0CJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+igAKCRAFnS7L/zaE
 w3agD/9cTOjiCHbpl2fxxuW5qYN6bDi0ZMB7zZ1fnapVUJhPlnRC+mB/S4ppXif5Iz0wUcX5Osj
 ecULEG14eKaMC7kl4KAaofPYbbmizA1t1IwI56MbldXxdHRpI/C7HCbGeRi6t9v8Q0Et3j/chNq
 u/d68/FGAbRQPmrm3S1EL36Okmzg3LOXgUOlbPD9DNDrFQytQQajnLjbArqItcx0dnQs1+YGaRT
 oZAkRTRbUoFYdSYGVVLq+Wro3kNB6tqa2RvCH8VjaCepESuMRvE5+T/wtWKkhVE2KOk61vN2mNN
 1WaX+QS/pNTH9w7zAOuCCBEZRubliRWoU9nfNaZiQhbpmM5XyUgn29+dbrQ5n6qA/OFF5zBtroE
 XjcPV+hzaKo33WrT9U1pZ+HSrR2jAGBN7FpHWZM50sirO2HAg7/Jq+U4rGIyPST73jKUMHexFoH
 UQQzuEgcHEyln0L4daW3NOyxrnPav4a8fWq8RcKx+8wLweNhzQkQk+CcIDZMvV6sk5ykbZ7C4Nf
 DGocl8u3Mj8Bu4u4VpvWvnBPAwt3s/V8P4owEbeMdPoD+vSMSEHPizf1GX9VSiL9sD7XUJFDTRm
 jfIniCo/sxMwV9JgC3SUHm0ME/degf1SpYehcSQpnD42ft4SJGBg2U8DuXqIlI8DDUCqeY7XRmG
 3hgug3p8vr2WBfg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20fe91 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=6QoJnI3ZdfIe3QQvswwA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: SAQEzYcMuimflCN0zAZ-NQlvqTENEGuM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX3ebfUtUrtmXV
 3UrpIivfIBsF06CXJrSgLldHtVNMI7b0QSQZaLv1/sSWV904bJoV6r1mPTw86QBrxsml2uxBCo8
 fqvjzP3Ph/K2Jhn0tH18F4daBNbgnPqevL2dbcYccccJpE7MRmpbwqMaYDwRnJ3wXJ+o6rX/Dau
 iQ7/41P92+L6RTXj/Dv4xObLjQCGAQRfN85M3jS+w4fcgdJapnNf+ndppGT25JCnkSroJXFXyI4
 absHG2/A4IeNdj0/2mZTcc6Bl7TNQjJvGb9oZ6+Xl+fJmDx+60/KORfCGOfpyGqTrv1KE95VZ1Y
 jSlkG37C4ym/HMuvHWT1e4tt+1dmksly3H3BQSkPnjhWimd5u+O/tNtKqAkCD0fOAnwrRTpC3ZP
 5gwwRZCWf1qUKKmKc+CI1999sYNvKflNPTjpgvHJmgYB+DewfVv+1bHmUI2NaSqtkdfuajKQ+5r
 iulqe7pmA6mHwKuByUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX78v1oGP31LqD
 Zgr0lSRb1A0zWb6Uq7ReFBDBOlQtjkVWd8hSoe5c3TNaL9Dn8q8O9Xv3N/Bm5xOBz3neavqhh1m
 1q79pwQCwhV/dpXy6FYdH+QDi7hdFp4=
X-Proofpoint-GUID: SAQEzYcMuimflCN0zAZ-NQlvqTENEGuM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

The binding now uses qcom,seca-tcsrcc for the TCSR clock controller,
the same as qcom,nord-tcsrcc on Nord. Update the driver to match.

Fixes: a222eaf811c9 ("clk: qcom: add the TCSR Clock Controller for Seca")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/clk/qcom/tcsrcc-seca.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/tcsrcc-seca.c b/drivers/clk/qcom/tcsrcc-seca.c
index f24d9d2aad69df7fc89e43fb35426ebd3493bc1b..d9b23ead16978653c3852e76cbddcb800ec8d82c 100644
--- a/drivers/clk/qcom/tcsrcc-seca.c
+++ b/drivers/clk/qcom/tcsrcc-seca.c
@@ -121,7 +121,7 @@ static const struct qcom_clk_ref_desc * const tcsr_cc_seca_clk_descs[] = {
 };
 
 static const struct of_device_id tcsr_cc_seca_match_table[] = {
-	{ .compatible = "qcom,seca-tcsr" },
+	{ .compatible = "qcom,seca-tcsrcc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, tcsr_cc_seca_match_table);

-- 
2.47.3

