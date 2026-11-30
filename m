Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041952;
	b=W2vqERnfqBTDpWgeZwG0gNbn5hZWBr7krB1SyApJ8vS8s3LLuNYiZRX6YGgRKNg4KB84
	 +Am6HxRJTkmr/JLT9VqzZgbTQZdNT676FZ+HBo+jGsWjgMfKZJxlcFi7RATMhqLgbdN75
	 NADALQRLtV85Tg87kypLYcJ2GG66JjtUGoZ4oECMVn+nl4xcEPf6Q8g1zIJxr2euwQd0t
	 Wi2zdHZwZjb+6MpS2bFi/6XwWSJDoob1CoyBylKhXFlR/j/LpfS9dA3KazWTRdYhORBjE
	 RYYnpr/uic4IgpE+/fvZe77t3mI6EFf1fkh4rDRGGt67NlAhVMXibdQEWnXM/H9PZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
	b=kFdlyDLzs+oCu1+x6C39q24X8VczdRQoY6tWPwt6nNSzNzaNfj1CXBKFSeuRnMgSI5Fe
	 BKYcQtlIJO7tWf1ieVM4o4e8fD9H6jXnf54+35U/VCspjacO4Bc3u8Q8zckM61uTJwKvt
	 T7g9M4VfjTrFJgf1rVowvTyYJT2k3zerEiz0Rd2em9N0TJlDIVX1UhEHeFvnJIFnp426z
	 IwxGFoQZiTiJ+4P9+4/pzWsxR7TjN9SvUxPJ2OGuvZf7fEdE1FbW8F3MxatZaJY01tozp
	 /jhKnEV05qQmf2g0Rjupq/Kq1i5B5HzbNXcXNXJW6bw5xWfE3odiVezihFyaYoERFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqQ0zT2i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkudjywS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82EB606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqQ0zT2i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkudjywS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxR62283525
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=; b=eqQ0zT2i6GWZSipg
	i4y+ejd8Z74gupWJurITJUPFDS1h3L4DAe2moZjXqU56PHB6IXzKqJ6b9x9rYmqm
	Ue8+5/xsfXEXyvN4TVIJ/uaG3ZcHkfCsSJ1TmHBV1lVeETNgFHnPGjw1ImaLW289
	w57jX75qjhZSEI7ngSf3Tb0w+lLM8BnVOuxgrRZSnAmqZwps8x3uDwCkGD1vwrDf
	7wfKbv6skZQ2ljvxEEWagolMYyQ6wLUEhtuVKm5QAoLyfCgN88mxzCTjNzUxuqqO
	qpjfKB8AO1WlPuiX5zmFnv/pBe6vbQ0W0yAe/HRyb6bf6dr8664NR7/KUBPnWOpJ
	Zyleyw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrymr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:32:31 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5eacd2f2229so8209828e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041950; x=1796646750; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
        b=GkudjywSBUJNLQoQ1SO+coCGzzLhHYoQOi4oGzKxB+P3BplpO9IiazurgKUjFyW2I/
         pZ7dwUvkDXL4N3fdy2D42Zvx9ej80XJCw1M9A/dtsNAJ6OnLmMhm+5pKmGGuoy3TJwWC
         D0jF675E52TYeQuv83DzkWJNcDST0xN4hWS063Z+tjaAv1WscyGAgvzGrzlPki7tHBeB
         pSKcEG+0CVjf6+ZNSIOMxAns9QMm73bGC6BioyquEMYA5x9fLw3qJ+dOKihoC0v/daVN
         rsuxTPIhLZwTjz1YZ34GOsNBq0iI7Ti+ETRERvAwS7KDhO1AMsBZCgtJWMMzVOKof3ZK
         DUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041950; x=1796646750;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jiLJJKfE4QurFM3q/VpgH4z0yv0TamOuz+c1YSJ7j/0=;
        b=jElbrioBgBS7CqSPVRVkQN16irIvZKLB4VDwFSNWnkqEf1gMLxlUeljeeUXAkTZ5c3
         O56OPAW6+RsFqjUFkMyy2KW3bjXm5ImBzwl5kEdittF8Lc9D71vwTbko7gjoTzX8c96i
         gF1hTJhvuDAf/pbpTSQ3ULFSa3hRWHPDNeVpbAZDlhUUsxcorh0+XL3EyIIkIOzMoHS9
         0dNMVuOKFVa1rmrGvR6r+VMJdsiZtQGwcbiUTS1jXPnHzZ9ck8YMNa8atruTGWE6BVhL
         8tu9OGUxpms/0JQG+m4ImiMdpSds7wvHNwCtbYNvsr0ru6DtxYip04+ynN6mE+tHBGtt
         yrTg==
X-Forwarded-Encrypted: i=1; AL+hErG4L9B/qaqxYMfuSyZzO3ObEM6u5+mHqg6+PzpG6f7qVTB5KBV4uPcOislD091k1ymPCwQ2cPq9zhh9Tuah@vger.kernel.org
X-Gm-Message-State: APuU4Z8uW7BExw7yzDNbFqM38eFPHkfel1V61QfsAnyIUDxTsybzHw86
	JJZol4pGFnNEjQRAGops4OU25A03NWUYneZKUoYPr+mA0wmcEPrxiYdFKSskMl0eyYaPw9D06Sh
	xgC6kk4OYgkU5Vgbu9H/Xn5UMHCba8qxMgAUXu7hIbVLHusuM9n+SFgetXO7sHsPbiay8
X-Gm-Gg: AZFdTZcTbjeGx0Y/L+GBaGCK5rAutRDnI6AgEi2gxqEmEAeHy0V1wDo67+9j3DYj7FI
	4AgcN0fU/5Kz1t45/5RM/IFljIZ+1xB769c93m+FZe1us5gNOc0ehJBwo065dNKWc8eGICycKBf
	fA5nJqXXsAuFqDScBvfCbAMXNM/vkIaKOIvgl7rIV3OqzN6AuzAGK6tnPnPxKk+JyagjqHMCFNJ
	Oh1PXBX0+uDVzDpTBXqcOBWgEfFrR6Yl3eNBqKmnqkP7CddqeZsLmmffzV9DovsoOobbgXf4w5G
	H6aTY6ailtip66/T5NuUs5kryeLkTKTmtsPmeIoaSj7EeRY+ZG/MDUMySsHRZoT2tQJC1T8GPNA
	tmEepY/UPHPggtNwZdVhQD79a88tl4jbK+oJV0P8uZ90SPNdV3HVh4SdeCu7iJKzhiz4UTO5oNW
	R0Ch5LyUPQVExSgF4Y9uBtNzG1P6jytDIHY5p4xjG/tl+z82IEZcQtjwqrIpEyQbTguhXg1kYI9
	79IN1Gp1jnbfeJ08b+uK1nsFWx/
X-Received: by 2002:a05:6122:2897:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5ee8ad10ac3mr20686698e0c.0.1796041950000;
        Mon, 30 Nov 2026 04:32:30 -0800 (PST)
X-Received: by 2002:a05:6122:2897:b0:5ea:be1b:1b66 with SMTP id 71dfb90a1353d-5ee8ad10ac3mr20686658e0c.0.1796041949539;
        Mon, 30 Nov 2026 04:32:29 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9846sm1073894485e9.11.2026.11.30.04.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:32:28 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:25 +0100
Subject: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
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
Message-Id: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d6cdf cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=Tq-tU-NNrmZTVJd1:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OsSjpMa2BLxMuuoWWBAA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: y8vt_tcsgVxweF5I_O3aOFhADPqSeUIJ
X-Proofpoint-ORIG-GUID: y8vt_tcsgVxweF5I_O3aOFhADPqSeUIJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX7yXq/SsVW3YT
 t8XRn7NitPirnYJGatzwVybk8bhUI+rGAXzLcnl9QwdiqWHHp4lR9OqUm2+T9b9xopid1KgUkZv
 iR+WwJ0j6c5lbASNB0ZzR7irs5FH+z8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2usa+ow/wMg2
 NqnBWseJh6ywfeUJc3xPis1Pqf7rlmw6RZYI+BWYIcJRB4OmSG414KeYF9871TLL7UHIec8D8pW
 thjAoQghogEZq6r5yI4uoH5bWZqCJTkikUZjWYADYmHNQKluj6sxoz3RMii019oVLMBUB/Ou3Ms
 CsbMvw4GeIg8+7MHq35oK5/LftiJeSxKWiNt9MEDOjiRMFRE+8/pOvpVMhwbojjGhKmKyd598WM
 GLiMAJWmrkHrTT/aizMr8H0YfilAYO2ABbd+0xYlDNRd5dhOfHp0mYiRNVhg7seTfyRXmf0sbqn
 dY7VUB1dQ4zqRURD4RNUlEbQegOTsXQQDH52wT94gvpf/fQomsnn4lItDDEwgG+Al4+hOOpeQQA
 /6ilBFU+HhilLaWIcdmv9JwlqjEc82aEhQhxJmkjpxEkc5DEkt8LGF3Niu+4H3PcMcLBDSdKX+c
 sPUFrWS3uSNK3hX9uqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
runtime PM: the device is marked active while they are on, and the devres
cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
the device synchronously and so disables the clocks. The error_i2c path
therefore has nothing left to undo, so return directly rather than
falling through an unbalanced clk disabling.

Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2ade1aec9ce5aacedd 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+
+	/* Runtime PM owns the clocks */
+	return ret;
+
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

