Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283751;
	b=1LGSTzJ8rvj+Je6CLSnXzW5kYx+qmSceGKrnAfPApXWp7d4vYJe2a4ljBJAH7/wn56jg
	 1ev+x824+X2NHMint0xRxNIuoKZMJNMsHlK7HdmpiSnS0YfTNDqUPLCQjiefezVoOlHcO
	 B1cDiYkZfoHEj9yE2W6zwF8X9sQPdXPvk5iGeB20MDCkcbJNT1WtZgTDwlcahjdoECrim
	 NTtJlUFFNtph4ETDX1zP5u4pnqwAD4Xaw8WrVoLClVIIAlu9Qu5s+th0JyZ74k7uhxrtf
	 6qftABFcWMKNp62p45mbaJg73EEAX6EO/nkCKXzqhFJWhr2WpDFu0gRygn+2Eaw6h8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=;
	b=s1MdYM46e5Wz/Lgt4SS7kd+wuoDeW/jv+nx4iQUVnZqhblO/bvzWXQ69tdNA7fKLYzLz
	 fjq1+6Muicp6+aMM22733m9uirKvEf5NzfWk4DYTVOeIAegRmP8uhp7x6fse1OZeC5XW8
	 epB0U4FDCi9DyV6vXj/RU13llu/zmyZt17txwm/qNgvPIMiiCBVT3bhGNZQEfSdG+RBKF
	 XKAP2u5tD0PU6tgH1QY3G/vyXUfzYA07IfwFRvt4UGDI5tEsNE6dCt7QmKXFNrhiow8Gs
	 OheTPBM9nMrNYun0yQ46JQqcjMwWuUA9kYpNfITJknhYNieKjBruRsqYMN9KSEmpYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nLWMwnow;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK5F0iwV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F07606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F07606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nLWMwnow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LK5F0iwV
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jnos3478726
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:42:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=; b=nLWMwnowUqXFjcv2
	N6p+U0fFxVUjACCaOM+dgCAkLfm7iB2jxavm8Ceg5y1CVz71igYA4Yg7YiDxfnWB
	reg+evTQCii0I9D73x1qOhUFnAaFPtsC3W7QmjzHEhzcoEwvFZsn1XBUsDfxfSKY
	0vzUk1HRzxvB9+BV5KB2bNIUPRotBxwKUUc1R3E/ZO7lDDpeEUq7dZzzNIw4jjdN
	Q9epmVx/I8j88nQGS5KRdYHXi3QPqRafO+pWIzbrmK03zrxpwx8w78V4oe2UV9pJ
	hzit4v7F0BE9inKGbfKCqwRDy9Wf0x+LPr/YIoFi9/CYSv+vzhiY0FJP5S7abgJT
	Uz/8Hg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395g8u4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:42:30 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a08903566dso555832b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283750; x=1796888550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=;
        b=LK5F0iwVsWA8P8wd0Vsh2yjbxzxi0HR8dx0xqUK7dRpoo7br+h2ScRSJpFBnchfbjh
         wfm/jfiG/v3FvUOFQaZ4jn7E8dwH4/JRK79pn6wp5LvEkHvF4PaoY7Yw+z1rxc0XLF8A
         L1Y7SjZ8fxSTiSlNxUGccla+iND+qYZo+kxtTHW7iRJTgfR7Aedy4B1RLS9PBAZHJVQl
         RbFLRlYx5RThUyAFvSH4PfxnE2YTSIZvB1Me89MMJlXiTgexctVE69iwyUAzy/dJIgXF
         xg46rEmz+U2Bix+U6N8jTntFqZ9LuS0x6aUfP9VzsT2z3Zvcyjes1XOkzJM7loqBBnDb
         UcEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283750; x=1796888550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phNIB9VGbyr6ArazltQmTWnavp3M/jllbONk7y0S1IE=;
        b=DDny+pX+tqKWqDBs9dzJTb24an8+98QhNonVzxX2+Ka2nkAcYTaF3DA8mKv6zo8FmO
         V00gKRt9f1KvntFYs8T4J6pbnmGrVfNNv5ze+0/i5QAFZ58kV2XG2NDz1wtKPZpXBRhp
         lXPoVxWUwrZunc7bpcUt6wp6tUQrXAXGYspt5RGPcOGjy1Hy4IfY1Ndl3DwNiBidlj6x
         SDxAEk9Ix/0hG2LdWyT3ZGem+3LkdGiEz2Oc81Rq36is/Az5M/+D6uj7CJhMQVlADguc
         NGyjStY/7qkTbERJ0SkvuxtSTWdXJsLvFbBlJbNWFe6gOva3SWDGDLWztUwA9NEGOVvc
         I2Vg==
X-Gm-Message-State: APuU4Z82RVEnRv89q9mPTj1uKsSHK7e3B/oZ5QeBp43y5VYyZgrzGC3F
	OtXn+sZ6EB5aWEBVRmYkH9MO7J2RkZTgTCPJdYJgV+iP/6Xg6pYzd2vVDx3aJjUI3F1cxrEc3Zn
	RFJloAZF5nzEeDBkuV7rQuUwNiHWHYda5UJJRaSICtKfjyEwR+l3BtUc16yAaSQO4cRjD
X-Gm-Gg: AZFdTZexg682qvwNpKHAMivSQpQAcJDRyrgpvqIjqAa/voXTuiwnfOaCh9OYCRzXQmI
	0TAY3m4s3JTtcAHVJ6BphlJWntgehPZlZk8vOglytFs6o4PJ41M/zhS4lQBjI3/uXmL3CtGumxm
	tWUewqXUm7PG+I2871JeozKtF/690M3UFcdlZewVp/k8MsqbjPVvVRbJfjpUzGr1aqgXxiH+WKR
	20X1f/8vzBBfjmcVZ/aMvBs+MV7H2Kyv699+SfwIYgn+5iJP/iD/C1DBffNIchqs61Vo33tT5Sn
	zBmD1PD9R8YxDs0ZwtlYBJhNY3VGAZC++iz+h7YA8whtFeMCEg7wJQFfcXzOSqjofVJ5Miaib9J
	wwxwSGKInJlQu/mTN/W9FCxA0Pi69BwL9XMiDdNqs+5rqbDS0s8nxeERUFAvRUQYKLw4NhW5UoZ
	zf
X-Received: by 2002:a05:6a21:7990:b0:3e0:c2ce:3f71 with SMTP id adf61e73a8af0-413f8596ba8mr798858637.37.1796283749640;
        Wed, 02 Dec 2026 23:42:29 -0800 (PST)
X-Received: by 2002:a05:6a21:7990:b0:3e0:c2ce:3f71 with SMTP id adf61e73a8af0-413f8596ba8mr798845637.37.1796283749183;
        Wed, 02 Dec 2026 23:42:29 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:28 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:04 +0530
Subject: [PATCH 2/4] soundwire: qcom: disable runtime PM on controller
 unbind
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-2-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b111d66 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Ftf9rLehk52tGWtPv6kA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX/qbTdKufnhEc
 kJQ+FyL2zrivFvtpxSrH6MupYtCCT8iPDeFwkLDggFfubaqWKKNBUNiYLdwV1xj0qkTJ4/dQRN8
 0cvBApwskxx/mGRWdUM4x2MZQF+Kg5FuxG9rPHS1b3u9n8SfULIJO06f5aAQTtTnZICkCxxddzF
 r6+9I/u2iY2JI4rvpT8cMHEOlukUwlhfG1SMmNwXCLJOp8Sa+6XDHtAvEzvyqmt4POkGa4C9tDD
 Oyi4nuauBtUF1AylDIXXonrclQPXirWeWzosIlJXTR9F/tNfq5LtVCUGkLvD6tpPnDe3OcPxJJL
 Rwq+G8Wk/8vPs42VsMhqvo5gOwqR18z36ci9Bf48nSialY601Tb4YagcmhcC4GGIOU1RMuNWHxf
 HeVQAmDobIHvHTK3/V2whbiGQeFfMpMJRqT+y1HOaZ6XORr7tKYKu0nq/TrbsMfMTwQ58sMKTJO
 1JikfCGMyeURSG5PbGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX8VsEO/3Vc5R5
 i/tuqTmfuZf9PrjroIJA+64AhwPjo/oQ//ZKPAWTP6/WjhCt47CNrx9Fj/L2UL9W8+e5AV9MEBq
 obbI100C9KOc8iMFdyQzY3xEnd6CtYs=
X-Proofpoint-ORIG-GUID: 0LEMzM04NOdFdaJvR4w-tetweb8ShT9O
X-Proofpoint-GUID: 0LEMzM04NOdFdaJvR4w-tetweb8ShT9O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030030

qcom_swrm_remove() does not balance the pm_runtime_enable() done in
probe() for the default and primary roles. It also disables the
interface clock even when runtime suspend already disabled it.

During an ADSP restart, the controller can be removed while runtime
suspended. This can leave runtime PM enabled for the old controller
instance, or disable the interface clock twice.

The dependent remove path already handles both cases. Do the same
for the default and primary paths by disabling runtime PM before
tearing down the bus, and only releasing the clock when it is still
active.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index bd44d8913267..d23d6ec56fed 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2051,6 +2051,10 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 		return;
 	}
 
+	/* Balance probe()'s pm_runtime_enable() before tearing the bus down. */
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_dont_use_autosuspend(&pdev->dev);
+
 	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
 	sdw_bus_master_delete(&ctrl->bus);
 
@@ -2073,7 +2077,9 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 		ctrl->peer_ctrl = NULL;
 	}
 
-	clk_disable_unprepare(ctrl->hclk);
+	/* Skip if runtime suspend already dropped the clock. */
+	if (!pm_runtime_status_suspended(&pdev->dev))
+		clk_disable_unprepare(ctrl->hclk);
 }
 
 /* Check that the interface clock provider is still present. */

-- 
2.34.1

