Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026145;
	b=ibbwAWxJ2GPRFo62QDpuNarz7FszB4pmo6GoqRUyHZ37z6JSAbkcfpNJxrFGtLX3GaEp
	 cIIOpN28migYfvy9sM4LAJJBLuEFx4+8OsbBkZEiycwXn9P3sS6Mvn30qxPVAz5OaX9na
	 z/jFixGypeCT+JL1szDdyQz9C2QUejWDwdVd7M+6M/DN+VmRWqCv96qdBHAZ5Zq/dKOcH
	 Y42zkZDdwJwOph0ONCHLUboMe0+IyijMU7sY/NMfFaWVZSfmBim1jMvOZ78Cixls/TozJ
	 1P2OCzYCKLXlRan8gcxPZmsQC2AO5kQvwUA6nksu2rqrBznmdexaRt2OlpAE76IczIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
	b=PL3KJfrv93E73eR+uyqF4ToUIcHuhp0rau7G8jAdUdmMt+mQXLnsgv/HpcMSLtP3fEfq
	 VSNGVL+nQJN+T/s7uCQESVOYop3liXkpvha7655iJjiKnZkOuukEdgvvP9RDMu/RTRAAL
	 3j5vpFbMe95TsChVO7TS/xo3FOwyfU+qHnd1bhbbTCLDJjyvnQ9hSmnkfXyTLfbKfz5nl
	 +fWuW7x/K+83PknQXtlNyHn6FU3s8fPqfdAr0fh6Ay+gPGGwPjKp/K/b0PvozRc2zW7uJ
	 /KTN6aFjCMkE3E9iTKvDfIOeXDJA4noNtz+k24bSvQ06IDXzeq8MZL/mUXjVrC69dsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5QWg0xX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv7EGKiC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D29606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D29606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5QWg0xX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv7EGKiC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GTTC1298853
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FgC8gp0E4/zzeQdSbGKtaQHE
	6Da5NVYrtPPJK4HGfJM=; b=K5QWg0xXpvXyzezGIjA0ZVC0G+aumqLUZmeEXdTM
	KmjxMN0+TFfBHdMJqZKfGpSXPGMCbcTjuc6yQdPSyqwkv3RVng49WxHFaGm0RRaz
	RD1M68Vp2/a3lNO6zHGgwtyKeHqE43sc/bknCzBnsiv36pipoejlk4IEGXl4QTrh
	339IzfBzyAJLlUUif1Dwwe4Jcv/ZHWWWQcJx8VkLaQKszoH9DvNU3g5SA/XkGa4f
	RaYu42W4sRBGZDE3mK7LBBr8IuF9awqpKBKGeZdpKBkj4G8Thtd0NGO8ywtUTpRO
	n37KV9TaK+UpjlYNTxHV8akeu2kGVDD8WqoNlzslTclAwQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7d95e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0381f07a0so103698935ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026143; x=1796630943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
        b=Wv7EGKiCcd2jrAIrSTK4QzZHvUDM8Yh/JnBDpxTdJKehDZwmGTo8g0BD0MKrt7LLy3
         1fuMLyo7ZqgvncsS/OB/FB1l8gVVcb9YZV1ctDbBuku7dHmxGrSrIukjWwChxdlhh536
         JdbPpBdZXI0wKKCn78DCBF0r8BQofILyP9sS9EWAbpDcTjUWp5EDZbHPZ6t1SBthoQ0N
         bfJz22Ofj6K1umls3EdMUAimnTMUrl8xFh7WplU1S6oP4umiJD9BQiXgnmU41S4FQQiF
         gocZxDsN1IxbWofhPN9a6f8d2Q5jjBMIJdtnz1bkaRwWLMlKvFCJSL4dMJcD4B2OfIYR
         0mDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026143; x=1796630943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FgC8gp0E4/zzeQdSbGKtaQHE6Da5NVYrtPPJK4HGfJM=;
        b=ttOvFABQUMZdtQ3TfCEuK774BR/ODTHLCVXpeKEzkli0mhyxCJyedr1CTOPHqsR0ix
         /7M/Z2offqC5h5G38InnfvRzA1+tCswHwazt/xEwJsUuZl2KJT29YyAqN/VtV08ikVRv
         g4OQ49T8Y+MIYNeBcY2Inq2n1sfb5+QMC/RtH/I6qGjKOld4lpUU3gd8rWl3X3y0TRBh
         6tBrIIGuhlISfhjC3c38CVMT/zXp9ek8SXikF9E+XYJypGdNIqGEjVwfbtj466OyTrht
         fDMhx/pRJa/d1qaDRAta8TRByWg5dxLFJQbYXzn6r6sCmTEzHkm9BCEV4Xao1lCFnOjG
         mhKw==
X-Forwarded-Encrypted: i=1; AL+hErHVEnZs0XKi6g5mP6VZ3atMkw6a3GDQvA9mng6cBbqsv3M3F0dCce7wSsjotx6gR2FCf9O44bjf37xCla6c@vger.kernel.org
X-Gm-Message-State: APuU4Z8mCSVEX+9b8Drm/5OYK32k2MSCs0F6ptA4j3Rhg2R62GMISgIC
	tSvvhfAi3jelIJr3rrs7VqLDOHwYf1k/NvxpgRGryDXoYpwtRcZpq83cQq5tUclkdSbePpmKHYc
	84zWI80+IPPTohk+b03QaIaosgojLlkAE4a+uaFr14GQS3vy8Gi09EGn9jjZJxHnNbMnR
X-Gm-Gg: AZFdTZcrODOAwVltGUyvIuNsC6P+ixC6OVpo7Pz0GKfyUU/qG7Lg8eTChIH63BpGfPs
	kiGEkIema7sQHcL1Q5sNow+AqqAn7kqz03++XnmfmzEQQBx9PpMMnL1rzLEAl9toDUMHJ+W0e61
	/g4I+8iN4eVGPiqft+iq/lnqQh/gwRwyG3fLoQX0LPMwK17D7tsefQSxhnm5OwLb7JgRSRdVC6R
	GwwN9UtphOVi8U9ckaWLtBjZNfXmNdzA6ekefyzuB/BCuxkREeLXjrqQxAAp3x9XEysZ2N8ao87
	YvM6/W3rbJtJs4jlL4zBj0zD8bKxCaywGTa+Sc8+vQRqMrOXYuSuIOKOCCL470pND/TYkxo7504
	hr8fT2+mJj2TurINWXg6v1V8uYN+j80qLjZkddRFlMcR8F5kysOQdGNzyBmCKKwdigBJR+zrbCQ
	Lj6ftrt1y19LMRxiPl
X-Received: by 2002:a17:903:1aeb:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f0a5868268mr172896795ad.0.1796026142733;
        Mon, 30 Nov 2026 00:09:02 -0800 (PST)
X-Received: by 2002:a17:903:1aeb:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f0a5868268mr172896535ad.0.1796026142258;
        Mon, 30 Nov 2026 00:09:02 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07877d6afsm132657865ad.42.2026.11.30.00.08.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:09:01 -0800 (PST)
Date: Mon, 30 Nov 2026 16:08:55 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client
 probe
Message-ID: <aw0vFxVaZ4Y0eRYU@QCOM-aGQu4IUr3Y>
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com>
 <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com>
 <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 9vE6Hgi4vmmyFuonATk3WWJPf_ZSrHjR
X-Proofpoint-GUID: 9vE6Hgi4vmmyFuonATk3WWJPf_ZSrHjR
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d2f1f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8G2HQ0P9srmf_d4daVkA:9 a=CjuIK1q_8ugA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX2jV+wY/GVaCl
 hmDr6Ajt2T6cVDS/bzWdveeRJ3i2Qdr4dziC9eC2TKYLvKkDDhLGV7/2rErwGx+qgYS7gNSPsB1
 l5aBzD7YfsoETPMWxntquaH7P6re3Yc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX2CLV0xk5fWDQ
 bsxUeiTFn0oLNxT5hLmhw5XF+EF2OR9HXaMTSGZ0Hr17kUf8g6o5KbGOQkb7ZBqUde8Y++uD8VY
 Lat0uEttPQKcHjIa/0EB1c1S5ynx6q2YE6OyRd5bWqx4FJ/dfLdOMlgUmkg9uJnfNtdO3u+Gvf2
 JfoPv5tiwJaYHG+tIuh6VLz+a+reuTKxJWuYmfWG4Q0f8PE/PvBIzkkvh3rvQVvX5OrZqYK/47M
 Swp6zv5ymGh8Tr04MsBFwA8r5Sv1TtVwexx7Nla5yaASQPkETki32DuQi7O9dUIgbPHn4kF2Rr+
 UazaYswTkgdOeSNetGJ8mtgf/BoK0Og0yo6Dcj/Lq4RH4NUcuaemEsmhYT00mrzcXMIfuZ6SqxY
 k6ItaYiC8AXeWbIFCJS+vtmN9GJopaioiZk5ftmptLxO+bCDCsErIUE0OCHulfouFzz/uBElRXQ
 lQ3OIPeZqdLcuAEVnZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On Sun, Nov 15, 2026 at 10:00:40AM +0000, Srinivas Kandagatla wrote:
> On 10/22/26 3:41 PM, Mohit Sharma wrote:
> > A GPR service driver can issue synchronous commands from its probe path,
> > or populate child devices which issue commands before the parent probe
> > returns. The APR/GPR bus currently installs the GPR service callback only
> > after the service driver's probe has completed.
> > 
> > If a response arrives while the client probe is still running, GPR finds
> > the destination service but cannot dispatch the response because the
> > service callback is NULL. The client waiting for the response eventually
> > times out.
> > 
> > This was observed intermittently on Qualcomm Lemans and Monaco platforms
> > when q6apm child probing sent an APM shared-memory map command before the
> > parent probe returned. The failure has the following signature:
> > 
> >   qcom-apm ... CMD timeout for [100100c] opcode
> >   q6apm-dai ... Audio Start: Buffer Allocation failed rc = -110
> >   snd-sc8280xp ... ASoC: can't create pcm MultiMedia1 Playback :-110
> > 
> > Install the GPR callback before invoking the client probe so responses to
> > probe-time commands can be dispatched. Clear the callback again if probe
> > fails, and preserve the existing callback ordering for APR clients.
> > 
> > Fixes: ec1471a898cc ("soc: qcom: apr: Add GPR support")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> > Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
> > Signed-off-by: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
> > ---
> >  drivers/soc/qcom/apr.c | 15 +++++++++++++--
> >  1 file changed, 13 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/soc/qcom/apr.c b/drivers/soc/qcom/apr.c
> > index ea7f83916d8d..829e5c8fdf98 100644
> > --- a/drivers/soc/qcom/apr.c
> > +++ b/drivers/soc/qcom/apr.c
> > @@ -365,13 +365,24 @@ static int apr_device_probe(struct device *dev)
> >  {
> >  	struct apr_device *adev = to_apr_device(dev);
> >  	struct apr_driver *adrv = to_apr_driver(dev->driver);
> > +	struct packet_router *apr = dev_get_drvdata(dev->parent);
> >  	int ret;
> >  
> > +	if (apr->type == PR_TYPE_GPR)
> > +		adev->svc.callback = adrv->gpr_callback;
> Why do we need this check?
> > +
> >  	ret = adrv->probe(adev);
> > -	if (!ret)
> > +	if (ret) {
> > +		if (apr->type == PR_TYPE_GPR)
> > +			adev->svc.callback = NULL;
> same

Hi Mohit,

Do you plan to address review comment soon? Otherwise, I will just send
my version of the similar change.

Shawn
