Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566284;
	b=Zm0zGGL/+WcQ3LlaSFb/6baj3qpUooSbPh32NC3/SAC52HvcdhBa2595Vl5ftMWyYpTH
	 Ybkq0lbyQktLmD4SFoZmY9AxXPT8Oc2lmB6UR0GPhpmLkWwbFTpsKxZXNPOz3Byw0iRni
	 cu0O57wGucrXllEy/chapNMdi7PYglOTsYntWcu3p9v4d8H27yXCEWpXh3SDqcR7tE3yo
	 AV63OZ+8v+Crd9hchlxN9Jj6QftoVXNqFYTIdcX70lLvzD+eHhpojJfxTNC691c++hFMI
	 PYQnVzwwq2AC1y/o9cysV0exjGhH+uInM7K57z+8zNgpIcLOm4ua0SLf5HYii7G6nOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=Wy+m3CRs95nYN5WktcvSwysJ9e+R8Q2qv26nFtvP3DFM7CniL+2vwHuCU5TsiEa5TCNB
	 NiqkLff9v0aQ6TOTkPV1206kdPOjk+wzC14ZRwekJUxcC+C/ho+s+Ndv9v3Zso3zTvwaN
	 mPpSNiQcca0rgaYdNWsfJ94NmyukETOmn/hWVl80RCn5+HNpcYTjWA494EKxX/CsODTTs
	 +HsBChwMgS6XhNsr/MnhNnV6QEUtRCbwNnGDj5mL3VEyyNQcqwSl4jU6ohprIyngiMWUY
	 h+JzwQhdPxaVXnfsbI1F7RmGW8Bll81TlxzkBfdxO1Py18WMYQTVmLSX4nGJmWrpHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2215A606A68A
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2215A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=En8poPGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SQMAP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBEsc409548
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=En8poPGty431Sx+4
	6IUYOr3NHQaumAYVVoWV5dPQpVW3etKHWUPDofhUAYTZDAyVUpWh4XO1jwuRfcae
	HMjXPqBqwQo70OKuqFF1ecDC06NjmTqotDCrnAJPze8i98W0tIl5K21CFi+p+BcO
	PopUX89bhrdEcOeHA6xu9Hwz8kiD67+lGqi46LLLwZblK160H5FAxb0TYweZiFyx
	5FWGRrlH/GUju7xtey4SkLg/Y7rX8KDFYsE4pcXhpeJbHefYQnPCEH6M/gfgLiVb
	TQDcDECguqCvaXpcA3AkKcfn0KnVBa6R+HJ6DO5zaNsmDQVRyPDoW+iFrLE6Xv2l
	WdGueg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gfm5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-934963b2bc0so1175033585a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566281; x=1799171081; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=Sn9SQMAPW+zGVJkbhbaFSdy+aIIj6zXZTUIseFWW5r2+k7h1TK0g3EiwLcPmHphiN+
         d8KMZVAa0J/Aqz6RhbhYlqXFQpdHhd/9U55KrbRazYqDgD7s8dnB4Z9X2KWgcwIJowq2
         G/FMUo+MUmTI8iH9W/Lfv2xSduZZV17HvnbiMrWHR1ArOUIZgfg/68RFLNljcMo+IYmn
         3pDADFnLQIzk2JUscYzGzdUQMPdMfvGgKWaMbYA1eItL/L/Emm18AcW1H/oZtU6plQlM
         umdF0DUTqCleyBmspq7yApDAIvxcdKD2euJeAzogtuI5SSZNk4IyqnZiq/MtNHtemguR
         IXcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566281; x=1799171081;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=YMeHEub7eExxvkPzZZqYV9Uq9lYLBM3yy92zWJjszQmOl8DPB++SYeBFhNGqzmNKky
         RFmTsz7445UaolZVDZ3l0tFrB/2giAG+Xh78AKXSkSka8T8bV2MiRma6PtB/n4KyVvQ/
         KmiNgECcjaQQfIcQD6FTOJlsQa+d2/x8Agc1qUYwAPeCrKYdSZneZUhqT8FXwOdbam2/
         SbzijqAL5M+6xZH/WI8ITDn6kAemiTrKefr+8F7PVnVKzKA6hKzI3l0ay3ZGhFdUA/I0
         E6wk5jCniCnpp27JtnrOMqCZB2zXZdYm6kuBYDmC7/tBRV7Y7U/J7Am7HklNmFNvf60O
         1lNQ==
X-Gm-Message-State: AB4q+uFvAF2wlr2+L5q3voH7MrF1WYOhrIy1KlKgz7/1YTQygFvDraGi
	9+A+dGsOXkkmY6KQY2t+dYciynMjPNrwsgghG1Xg4DYXw22X92xVOgSUY4Dg7Jx6ET7Btb+JhE9
	Krh+RiE6RORRPScBtNKWRyQvTplTkD3cSlDkIR6d3Y+1UHqw9XT00F80+4gx4TFg4CMH77zHyAD
	TjwEQ=
X-Gm-Gg: AZFdTZfejivxyt3NmBzo9YQvKFsZW5J+BOL2qyqH533BSoLmSsc0El2+lX0c7XBG+mC
	7hPEELnn+cMFXr3i1yLCW+8aYoUaCZQimCgNtFWN4I0w2Yq7//zfaaN1l1J7YLydfccq/A/IOQ2
	LFR0tPcSs0vyBuZMDZYL4L7bnRSO7Wwoo5/S/FogN8bXxrGnTH6ph6v5RJ51iMUUFnVe3JUMQ/F
	HYIzmQXfnqA+95SAL/TM7IDF9e9UO/P1PespVbbqWZ0fyDqZwNCISIHHAHko7o8H6qoCecPu1or
	HQ7rs2OrlC98tQcC2USRLyH67PnEuKyYAPeLwOb93eW8wIyIzJNeu4D3hXSjv+PIf93CXLkyvkD
	XhDv68e/I4KtzGDHhlcNwKgRVLH/ZNZrzSbHM6wnm0cf3y8r3q7LQFfSzaJrTkeVZo3/RLwHFhk
	Cd9LnzToMiS4HKpaRHyB5c1BUf0hmuyPN6KhX28zD2065wMeHBpV1J6oYTtRnFPmC8UALFVqv0
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257077685a.37.1798566281398;
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
X-Received: by 2002:a05:620a:3903:b0:953:7eb7:306 with SMTP id af79cd13be357-9562ad8df52mr5257072885a.37.1798566280762;
        Tue, 29 Dec 2026 09:44:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:18 +0200
Subject: [PATCH v3 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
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
Message-Id: <20261229-msm8998-icc-v3-2-2a9e88f2cf4c@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F85fwRNQPTCz934YunlFBlS2e9BM0y2+IhD
 6HHQwuFkciJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfAAKCRCLPIo+Aiko
 1WvmCACrwD1SZLuYVbVudsp2/aBvHpRS5oIsKG64nQy9yZvAZfUnuwU99DQNhVSL8fgspE9dKO9
 LyVj7KszAFZQvW8PuAxoqwnnbu9naRTbMa5bUcJPCyFrxv/sagZ+pk3gkX0CTs+HFO7srVdfWMV
 6PJiR43zkbFL2RrRpnMIFyvLTGq0h7p5OXRQf94CVabys+wZFyX0r3aPr3A8UPSBFBGQ1XBD3jN
 AQJqfCyaS7FhtWbVroV9LHrkew2MYv05ga2msZnWVZ8bH9xC+giryapC72kSiSEjykZF9GGUZv/
 tZtS53Rk6AvjrNy2UMPe3iQEdEwqs7/pSlviFcAlvF6VO6Rm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXwW3X3544YjUK
 Q8/rWQ+kq5De2Nv6+KS9iZzJXTbkTlg+qRCsRI4u1H5y/Mr9gxbgUN5duAydWki5bm87c8SfbkI
 HIqUSTU0zUKmuUJZAp8uxmLq0Fs19ynMqx4SB7ZcOBKLKdLb9n1bBZclvZtIZcUIz0IYj4Xmy9Z
 u+cfRTsYcmCZXdGxVh0xhBrigsNIQq2pKTKhtwe0ulfZELi9NnsDOzktRp4LJB4FqTx11Ve3WGu
 GO5r0AzCrNInZ6bx+CTCLceh2kpuOZJ32L8UqOeX7hXJjMsXEeQlSxxZmqozYcnXRxp4Sm31c4n
 Ov+FSOCDNvTGyGEJKGFJqhXXy1gEbyOSHWUtuokOm0xgOEAssGUVWECJXXYnRqqGHojcYAsKNfQ
 peQfKOtG+K6nxK7F04sHq0JldDMSQ4leU2YZa62wCKTKUOapr3nTHDwve0REUdjflZbzm73k4Xj
 LEibT68mmHwAOlb+rsQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX5bme7KBj4oOm
 evufRiDWmE05M/y/x39ajuBq5t+DYdrbmzSx+mHY3qEUGEAytlsR6mczlI3YNz/e5bBP84giV+H
 p4GPZq5LmFxZPgk7OvJO06O3vld7aiY=
X-Proofpoint-GUID: pnv4cCWMnyqmnfl7H_StbNnOlbVemPLL
X-Proofpoint-ORIG-GUID: pnv4cCWMnyqmnfl7H_StbNnOlbVemPLL
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b33f18a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290070

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

qnoc_probe() creates the child NoC devices (the QCM2290 and SM6115
virtual NoCs, the MSM8939 SNoC MM and the MSM8998 MMSS AHB NoC) with
of_platform_populate(), but nothing ever removes them. Unbinding the
parent NoC therefore leaves the children bound, although they live in
the parent's register space and use the parent's regmap, which devres
frees together with the parent. Binding the parent again does not
recreate them either, as their DT nodes are still marked as populated,
so they keep running with the state of the previous parent instance.

Depopulate them at the start of qnoc_remove(), so that they go away
before the provider they depend on, and on the probe error path, as a
failing of_platform_populate() leaves the children it already created.

Fixes: e39bf2972c6e ("interconnect: icc-rpm: Support child NoC device probe")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
[db: use of_platform_depopulate(), also on the probe error path]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/qcom/icc-rpm.c
index a533f0f15fbd..f2ed7b852289 100644
--- a/drivers/interconnect/qcom/icc-rpm.c
+++ b/drivers/interconnect/qcom/icc-rpm.c
@@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
 	if (of_get_child_count(dev->of_node) > 0) {
 		ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 		if (ret)
-			goto err_deregister_provider;
+			goto err_depopulate;
 	}
 
 	return 0;
 
-err_deregister_provider:
+err_depopulate:
+	of_platform_depopulate(dev);
 	icc_provider_deregister(provider);
 err_remove_nodes:
 	icc_nodes_remove(provider);
@@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
 {
 	struct qcom_icc_provider *qp = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
 	icc_provider_deregister(&qp->provider);
 	icc_nodes_remove(&qp->provider);
 	clk_disable_unprepare(qp->bus_clk);

-- 
2.47.3

