Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588671;
	b=DUZoqvEVipXYETnd+xinOObR3YqQQ8BTfThAEzCDf9h3oQtFdEAlijX/PWt7lcvPy3WS
	 WjsB4UYX+PGQZqyww+ocdGovakzc7scwGPb9eLC8+EL6dL08+ddzUTS467BQV6eHyyHyx
	 tW1pITNbI4WXFSsP1l0XeqsokYBEnihZj5qRebGoh3HG0JYhgone0qTj5yGusayUnK6/l
	 G2wZlhDgS4U5RHf2RlOivi7UX+KP41vBTILlAiMsGfv0TLDTbJVL4gpE8LQbFOEUSdXFr
	 5/kruUsFaXfMFoXdmfmw2fyLQTrOyXVuOw+KblpiaIOP3Ugi3xe5m4kPOaWqmgwzRcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
	b=dymOpbdE3n3nH4+LMwPHTEZQwRbPbrwndr6bPq/lGj+jnJNh9dSEPxX8v4G7sa3//L1p
	 YKrimro/dpyXh7cVAb4GhNzqLa/dYr51NLh8K+vZ0GADWMWEkGavJf7E4GZCzzUiHpWrV
	 kRo1Wd2QPXCCp2iXEZMtOltRarhrSxO6bKZfXqDwCG7bnxLUC4PF/p2Uc/KxNkDST4aZT
	 UiBLmybvzJXww00HWziL3y0z3xRQ0Oyhpdnop/K7QNuQeNydBJaeAVjf2Kg67AL1NG1It
	 gHbCngoHnetZHR7JOS/BwK8VSBeTzf0eKbtnRYsp51d2vzs1XSess/kpfwuanUU9r0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6uK9AME;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGrOEZXP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF85606A337
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF85606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6uK9AME;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGrOEZXP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvrc1844574
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=; b=k6uK9AMEmxKadwI7
	ygqdJZadI3wU1Hkvc9RVN3jmXUguV+tZ+efTumP1Bz1joIBHO1UuZtyNdGYVhzxB
	2A7WFngFkiuqVPpwfXuaVJd+6nuMrWwCVpu5/zsHMUOWF7fHqXRTOVbbyfuezAuF
	cUR2uvC4b/nhp33Ojv7+Oeomz179E8Pt9BBJYdHAEHZJC/3OF/UcW/FQqHdEMD6E
	EwHKKULcN7By/ODwwE/oWut0FJ3NVev0Z2tdE385CqJt3JAG9yyOMieVJXp6rOf0
	B8pz3KLyX7B1FT8+Q2vpKnb85BR0SLY+IYAGt6Pohujq2LEjDh1CxZ2UZlt7C5vz
	T/2mLA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95041ca2e02so155330185a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588670; x=1798193470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
        b=bGrOEZXPV7nsy+eHuNH+C77HEjxdoK7dB1NmDB7342gVmowsQ1IIY76+1TJrmBtLKq
         6O7Kz8ksFGsdN0EAcmjCdjgKb+UaGxfnym+O9NuQ2CRrddVnTdkV8zRI88neVjZ2pzgf
         NkyMors5gwQKDER6GQIq6nY3pW4SVYiI63pqfagqZ0OxLWdyaHjEuXwpviDr0Q0GQt8g
         ln+IULsiaD9rVl1O2QJVjjeTiHRw43Cfs3HT9ge43s/nn+ca3hbK/FM4mU25A6g9kGyy
         TfmhPrXlAxZc13VBsRcm1lmMcUdoigtrgtTiF18dyVunupkAiSgaN3db99xqhxpYosn2
         7N5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588670; x=1798193470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UmvB/N9L+YH11/H7na/q6Khsl8IqI9uE33FPmqkQ94w=;
        b=GPWbHrZXSFl1PbHEcxkrfNM2Z/kOhTeE/zSNGNtlbDbY9EJwIW8MGM40yLGLq5YYgC
         BIAbuTey5cKdnrxgGdkq3AUfA5U7u231f2MzCrgRTvhVsGdBmam7kLTGCSwkmJhSb6JU
         DP4NGInL2lvJuYu+A09X2ceERe7EoAGPtMQYFszR+cNO31czp8gjMWOpg7FWzGm4Ccja
         EMHyFjdWmt1kjUd+qGKIRoFGFz+E5/hjMoJWqn3SbAk+fkmAuYbs9BK0/TJhEQ3R95tJ
         4sauZ0EvzoWsATnU47JI46bcVfcXmXpKh09wH2ja7EuLk4xWFb3gSFkqwRmSNQXoCyLJ
         m0Qw==
X-Forwarded-Encrypted: i=1; AL+hErG7LL4ziPXn07mJUODx6hAu5oTd/OrSZVvkoJrrYrnZ72X9QUpZs9CnCOCCNnj9UkRdyJNJF8FPlRDrPmG4@vger.kernel.org
X-Gm-Message-State: AB4q+uGjVYNUlEXomOAzRw9FKo7f9wbFjdjNB88mWS5uKGAJg9MF0hL9
	pZdqBNxjB01ncl0aI77YcHI36nq76mQPwqZFERDRlSRUgDRYHjR4IKysNb9JC8ZDK6dlxD7k6KR
	tC5xeuj1DbbzQUrcuQe+XdQbNBFTi6jjBo1shC9QjytkCVUQ/NP83C9aeYKnmpw0mBxY/
X-Gm-Gg: AZFdTZfMuH55D7QIreDMbeEsNsPz3vORmU3LHZSAJkjZRX1bf+AKxms0H5m1vJYfFh2
	h5L5JGdPmlgIypRS5uLZpK/tSnO+jjMIiCo7Y7dL2Gbw8Orbt+xcrNR1XeIuhqgBENGPMwnbLUe
	Hw+OytEuJfhNrw5Wp1quTj69kA/ENXcMkO4JOfEiQCy6Im/bskevglLTRE16sy59fQ81vvrzn4q
	J3enwnSKm+SL9pEm1Tz7wlcmK+E5LyJ8xAipWqAdHNPfEmZxu9CURSL241Nj4lWaVWdBD6KioqX
	RV7IMnz2XJqbs+Vg6BktTIz6EL1ZfFmf2pECOdeP77tZwstt0zbv6CH1eADpHqyvyKowZXPeVNp
	LcWxotH367qUgF9TBa7vyKrhc4UbPVSOl1s6bG/3XPPZpMLIQK779mcufvd/9LVI5dFC6wcvIoM
	KPHFRkphopqbJDeuU1CM3mLrP2/UGHzy+HK+5aoR3ZVj70VCpUkz+qvn+OpqAvcVFP9+PPi5d9Q
	DcX6z9Fw7IcJ6VhjoiFhpwJiQinBKkVP3l3XM8=
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr627892185a.59.1797588669709;
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id af79cd13be357-94f1326d6dcmr627888985a.59.1797588669159;
        Fri, 18 Dec 2026 02:11:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:05 +0100
Subject: [PATCH v10 2/9] i2c: qcom-cci: Free the interrupt before disabling
 the clocks on probe error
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
Message-Id: <20261218-cci-imp-v10-2-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: zJ5k2b_zyUQl79MSiWcgT9w5_MKggoPq
X-Proofpoint-ORIG-GUID: zJ5k2b_zyUQl79MSiWcgT9w5_MKggoPq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzeSOAlaqiHmj
 eI46vPMobNV9/sZNEqo3qy+33d9OAERcwQ+/+c6s5lFEERvxoaQPErOXka6H45dOzNlyEibxaW9
 RHOgX1rMnWr8UozMBv2cliJW0juR6HMNmCRVSDxt2RSz2IVWUEqUaJz2jaMUBgJbaCAXG2kqP0h
 vIl6XJq/xny+tVP1ne1W5d1G8ZMlAgijgo4BKVY5ew3bPZsQWwIr74GPscMLbEANgrpMo+zqywT
 etIIe71BfDxAFYJxHiyL4vko6HL0yOjRFaC9ootmZ1z8SKaWdqb7SRrtnr2v7b+2NNguwNiQiYV
 To5wn4hVvHhi4BdFSXKwEwO6qrtjn34vfXc9ni7EohfDglrHLWLvkllouZANVO/oGO1xZofKBvu
 ut5UYZn0T0UHKeOMfTa2AoZFynlpbRLofUhpemWWlGlGEwtGKRgBAKENVlvQYXvw6plza5LhSY3
 HAvzpe7/raroJGcKJyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXy2Qhzsf0ze+E
 WRtUe+FER2pmo6Kr4wUf6zWqAcVB03x1sNb0MeED77geWrbaRaafF5x9zsV19gGAnchEmmlXoAU
 sPlQO+5mOcj8Yp86ibGs0be7+f91YbI=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506be cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=SmTTk8eswA-OvbwBaLIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

Once devm_request_irq() has succeeded, cci_isr() can run until devres
releases the interrupt, which only happens after cci_probe() has
returned. The error unwind disables the CCI clocks before that, so an
interrupt landing in that window makes the handler access unclocked
registers.

The disable_irq() that used to cover this window was removed when the
probe error path and cci_remove() started relying on devres alone.

Release the interrupt in the unwind, before the clocks are disabled.

Fixes: f0285c286bca ("i2c: qcom-cci: Remove overcautious disable_irq() calls")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..8e1b669cae6458f93b8a4512823a6325e3d01c94 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -779,12 +779,12 @@ static int cci_probe(struct platform_device *pdev)
 
 	ret = cci_reset(cci);
 	if (ret < 0)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_set_autosuspend_delay(dev, MSEC_PER_SEC);
 	ret = devm_pm_runtime_set_active_enabled(dev);
 	if (ret)
-		goto disable_clocks;
+		goto free_irq;
 
 	pm_runtime_use_autosuspend(dev);
 
@@ -805,6 +805,9 @@ static int cci_probe(struct platform_device *pdev)
 		if (cci->master[i].cci)
 			i2c_del_adapter(&cci->master[i].adap);
 	}
+free_irq:
+	/* Keep the handler off the hardware once the clocks are gone */
+	devm_free_irq(dev, cci->irq, cci);
 disable_clocks:
 	cci_disable_clocks(cci);
 

-- 
2.34.1

