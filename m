Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041950;
	b=5ZAoA3ZdlK4o+tpx84fcUuonGv2afZ6f+XyzuQMHH1W5YYLM8BGiDQihUaWbEo/OiOG7
	 KLFSlI/D/7oSz5r0GJGNPRbytT8Q7b8InFjl09CDHr/B5snxNsc34ru9AmctkyKWcdodz
	 QtUlIcEjhA/v2fbzUw7tPXj9GaCqyyT10s+zFAqDd7lgljWdPtQwGCnbGmyyst5S12b1n
	 fTsM13ibTBeGBVc0uT4doZTcH3W38JuoYh7hpr0gGXM7fyi9tHcHTfFPOOFUxum9muYFp
	 n0hIv5dT17gbeHA46ewSyguJzSCv6yzDie3F4jYEZF+TOqa7MO9OWlouRNcIuZE0r0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
	b=GaCvzofuMkBkJe1UjZqq4ZCpAbkUJRipa2/cP0gGo2g4WEqjbvnv/g9mpfHgorzFvD+X
	 Tkr9pFuZ8Tua05HEpLhv9m2KFhITwtfhOyBin0dkyGg3p9zIKX/7J8rVDO8x5B66E8w8Z
	 SV2TyeOL8aPtAiYyDoezlTUhBau1KSoGKxXCUqY7D2PhtF5mqM1LBf7aTW5vNO5kKAOW7
	 Yjtn6GtoCsPuqMsisjgift0hAlYVf8mT7q8sbF0qNw8/PQPho8w8pCt23CBmimrQnrh1f
	 FkRYhnd4ierbhYi2h4vrz4mfK/dqWFEp6OPl8eKXMZ8M97f7cJwQsoc4Jans2xyO/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbqSJuMh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rm9a5tT4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1FD606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbqSJuMh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rm9a5tT4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UnZ12283334
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=; b=ZbqSJuMhXyjxbaHg
	Vw/CO6DeQ+vgzn4j/HLVcj1FqwOOIYnXpf8MtLSFMZk3zLTuPdMvnOiZzgljM2Zx
	TSmmXHVwzH8KnteLxNZmZ0GlTlGkr3wagX1o0Nw3haV/Z1RR04r7Uda1rQ52lIkO
	djLc5O8QhYWRQFeVS8RkdqpLiqS713A2v6avT4XhCCCvD1FBrOcYHLTEVlGEFMEW
	Bx3LIeHOLlYOFlKhzzBl/3MnkzhYQISyAUsr5Wit/CBEi0jGkx6+UhQ84vea9cmk
	aZyrlyhmcJ3oV93dug1tJoCKme6ljECW41LddPUQH5IUJF2x5srapOELJeHqmFGa
	fH1dYw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrymm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:29 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57e469f8312so3846430b6e.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041949; x=1796646749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=Rm9a5tT4t16qIFUgAYhjzn985LnZqIIw+m6ZBT1qIdTfy9xY7Z2swwpjC+IO2sX/tf
         dqUTaGETtZ6iRvSPVocelr3MjXkkZTw7RK6wGceH2vSb/tV+Oefc4G71dtK+MH1qdsuB
         rTzjEz+GBLuU9AQ8fZ5LyUVYFreYv+hZRkrRFzZ8dGyARF4EGs625X8IQbzk+l58T0Sv
         OYuDIghrZ7lIe7cf2EWVx5maIipUs+KuI6rvdTiN30SkH3r8wm2c2UibLCQjWAkt4gak
         GdMWRKj1Tgygoh4XTl6qTuhBFcEMr/nZry8mMXa7oxTOZXMGw760hknIfpPIIXyVlPnr
         J7og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041949; x=1796646749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=RB9XW4z/Wn8vGJRC56jWv2ycKAQrSSYh4pknM8u9RCXsLyopu4kPRRF2LTdH1js5zS
         15/9CtBw7rJBvzQmO2FLfxlo697TLm3H/5Hqy8z7gWwpZswwv0xuVc/gsHcu35QpUeGg
         W2R7T/M1pUHtOt1KV7Ium/F9mSkxw6LMN1ZTQre0lwqAE5uWWMEFNcBEIa0tj/Qe/fAR
         Wlgey1rz0xnmo1c9WeeLMQPQZLH/IZF3sJ0WxMNs1KznlL+tFDNOaEPQIM2bZ2NY4gTe
         goS15QoUuM0SSIrfTUfYdw+hfrX1SdyNoSjfBzJ4Jx5mDRaRqenpZg2HantQ0OE6uhzC
         FXDQ==
X-Forwarded-Encrypted: i=1; AL+hErHFUJE0uHNSoobc1p8C2wBbFOidmH5Z7QyLNYDMRr0/bYP/BItfVMW12SxjBgXDhIOlWAHAjnbye5WVlnjn@vger.kernel.org
X-Gm-Message-State: APuU4Z8wsHEB16+Fqi5anHWGMT2/9i+I8OqgRVNS/dVPiJqVAlVPicUB
	jJmcqMXc9r66n0xE43lt0oTUfn+aOZThFDXf43eaB2ch3ITnyRLcZsnP0PRqYeoAEL/Zc+V9oHd
	52ZTm7BSFBFSm8E+hg7exwm4wEVJd/sP+YSdHLD/kvn1MwXkzBkxUE/cfpa1Tq1zq0ink
X-Gm-Gg: AZFdTZdvAfdzdziZP98CdD0ioHK8KOza5MLgv3AaZ7BqSfXo5mceLgUoONJVfamnne4
	R9rmmzLWBiNSs3qB7YSKXxraC+4Hx8A4elBsppbw0R784HygnkQsLJkjXWwwcyIA8mVXEBvvZgd
	4/sXhP/Wig6DyxqC1SruM8DYsix6zHutDJoWLPkCFEWlATbFpl0Zddf6dUMj7EAc50d+5swzRfo
	Qx0RnczjvtAc09w9cGIKJT2xo6FJ3zGlV+L/y8FCA66ULRIwppecNsAB6ogNLH+br6lI4dgrjAl
	jxR/0bzZHPneS2uC/7WqGQIJkdjQMIAsD4828ksL4d795a4vfAZxGhB7VCmPjxcEU5aMEtt/AZ0
	OWHGSYixy3o2/OJ2m0LfDpoYDxjRe123gq8WaSmwQDgwvInmTbwspHbSHQJ7zHAFKgFb98npj89
	YfP2M3CQKCSdKhTEvnip+lfp+qtkdvtve385rRDRSRvTMB6e1elyOTVwKeeTvIQn4l4IQTPzWoY
	Ovvwae3xQV9g0qJRlYmyR814vi2
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id 5614622812f47-57a0ccd186fmr30841814b6e.66.1796041948595;
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
X-Received: by 2002:a05:6808:4f09:b0:568:2816:33bc with SMTP id 5614622812f47-57a0ccd186fmr30841783b6e.66.1796041948142;
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:24 +0100
Subject: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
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
Message-Id: <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com>
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d6cdd cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: OBeT9CuWMXMqIa8C149utBGh5r8-RgAQ
X-Proofpoint-ORIG-GUID: OBeT9CuWMXMqIa8C149utBGh5r8-RgAQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2dF+YnSX5sXG
 ti+ZhkZbEHfqIEJhhf6QtPefSrkyn8vB5Px4zRszuci+xIqUoi/jBDSjYvjGhjdjzu/V5FUHBLw
 66LDsmy9+XohyZc0/A8mPjVJcRu4m9U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX9gg5FVt+nLVG
 0TsxAapYw8D03NvMeLPv3nSmyM9Hy62g36tpo8S58r1Hs3eDm7Z8+iBmZIoBeqA4SCTwxLzXVwY
 CYpOTpt+Lb2kbLvrYjl4s1zAwK+KwAlqbuI94KANeA+KS/PVM6VK/GUzRXJDVNnFgveRvi6l/V7
 BjEmVO5X2Lpxw1CeRsgtb0+ejmxOSEiJf6knTly3EyLYPPElYODzgdi85+8H442MnChmwODgCNo
 1cd/l0Zv0gKpHmIBlzeienvhTO4bSaQpmFjZyuNOkIUIgr9ZFcA82qmrb4EbIiC2L5CMGpPJbEh
 4KmWqEm/DCYrLSkgUJLul/zFsS73hOheQenKz7iMGcoROW/tIecVAJmvYtbL1dGT2QQO/sPVF5M
 bvF9n6yqOdptqlYQF45kwiu0hV+vl2unUDqAZYsWGh/QNIHoCn2MEYuwPkjCkZ4y6geT3rtObGX
 SeM690l75aZXaXY3eLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
 static void cci_remove(struct platform_device *pdev)
 {
 	struct cci *cci = platform_get_drvdata(pdev);
-	int i;
+	int i, ret;
+
+	/* Ensure the device is clocked before issuing the halt requests */
+	ret = pm_runtime_get_sync(cci->dev);
 
 	for (i = 0; i < cci->data->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
-			cci_halt(cci, i);
+			if (ret >= 0)
+				cci_halt(cci, i);
 		}
 	}
+
+	pm_runtime_put_sync(cci->dev);
 }
 
 static const struct cci_data cci_v1_data = {

-- 
2.34.1

