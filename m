Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225237;
	b=k1lVLtTz/oBTED+Ey5QpjhK2sO7G0CIO4zqM7Pn2AJoUMcSkqiMvKAUwidMtzzDRbDqL
	 79gOlD6OJCrKgL3FZMKnUqNgQcKKxDBit/dckWlJveGb/5OpU7y0+eeRHKG0p+j3m/dpA
	 nV6gZlZX+troM092mwRMExNf1tneDHkOGxeRJNYGEqoNftzJtMrLDGkrSYIurBNMbGHu8
	 YAA0DPgvxtF1f/JsSgfIZsU+sZD9Mfh43aLaCYpy+YXcT77X7CFvTzezNvEGN2AXME7Vg
	 VZjk+J3OBJXOsIU4FGTl95ADAO4Hrg7+atMCJmeh1jLTJtd/vF2HYg+cwBiLPsi8kog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225237;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=;
	b=X781XeawXU1Kll4bMmCI+jihRFa3zpxddVKKT5/7K28ZHZqjjyE64J3Br3ZHWhYpbx7g
	 g+wTsVR7zg+GEyRxFoScoXpFp+tRzceCiISnNPuMIj9QUeImmuZ6jh9xnw/QCSIovq7mH
	 tyY4Y9NIGGbrCCs1H+Cm2J9oleNtmgfIDA4ZyZoJtxFy1zXT0Q03EV37jeZG+Zk40/bcN
	 +jEYSAZ4JI3JL2BPFxnwA6aaQ3nkQZqFu3KKLXFvaVkBsWCoxqfwjTurVtzW5Oc+UVyCo
	 xCUi5IFUM5zFfmdQm4i09ATG3a11XzPyUOajrvKZRtV90TYPNibTb45Q+l9iay56aOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEubx6v7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="c4/fYoF0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFBC606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFBC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEubx6v7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c4/fYoF0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQgGg2604785
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:27:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=; b=bEubx6v7vIFG8hkU
	+f/HtctCpo9wnFT4G/0srXqOayhSg5yD5lgNSdbUlfjwSJ1bMvtQzhoHtEVg789E
	FhLNfPOWeDqx1Tx/b74FK2As3ItbAupPWNvfWSD95LQXfhMrewplGchK8qSavHaH
	8nSkrNmvS//X8y21t0QXgcjwdAdJFbFKVeFywT2jR+kZXl8hz7fj1IIxDBieEC9+
	8sjWs5rwmmN/DDYfEuZLTgSErSTCV70y7jXXBjavtItcmRX6Ew6OFLSi6/f88oL7
	BL59D5Rl80GtCwCLCrSVPfV+AIS1Pg+YMdMcCdl+MaRhk4bCyX+eIGv4hEzONUqZ
	2ct8Bg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h1mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:27:16 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2c5352d1eso591318137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225236; x=1796830036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=;
        b=c4/fYoF0bYC6fFQKE9SsbfNL9PSRuypraUuUzwi6sPKFTQT/4Pv5vnLRxkPgCgb5iO
         2HYkjPps/9rZkrFbJxr5/dg2rfv5og7gCBvU+gIcN/7v0zksvDmoMeTQ52YNRu0YbIDv
         0G1UVjF2M5Gw+plz3KsVawGD3xw5pK7qTqT3JGLxtNq1MRmfD+iJHcqZS1PbmJ65vVM8
         rYtDAA8o9XqAuWKtS+KqaWSlWC/1stbFihbp0kjJmaVpyl9uIiuMwHsIsLOTzh6N8Ctp
         RHt9Ij/mvc6Jsqg8nfaV+2N9aupjAeWLKYk2gDXd1KA1lXHfYvN8rqpcQegs0hu82ePc
         cxrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225236; x=1796830036;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQlMMrt4jgO/NDhQm4Hu/JLtOnlMDlxCXf2BH2nsmgY=;
        b=WdVUnbeHXWehhE89CfcSgIqBULh8PUrXYdJ3w0FM9AMtnfKN/NKURoEqgbaNt75Kn6
         VBft98jVyZg5xH7xhZqMAGHtQpN7QvIci6kIyvQMbDuyzLSoVzYzb/AOk+fsr++6Yhk6
         uiqjBBauBvtohMNockQLJ5m1pUcb934YgsX+e02SfqNDi+fE1yNmev7ngdLolo9BS575
         G4qipHa3IAhFyMPn4z4S2BvtzVsJA1NSg9WiDI1JKvq8o7UtaVoL0lSCP8Jcsj/gfxUJ
         /730+2nKKrPHMOG1JRCbsbtXN68UGmqiQJHTzXcqayn4x1pVZBVtUEvsfUn47CmF0JxY
         9T0g==
X-Gm-Message-State: APuU4Z83gufKrybTyq4hZY6e5nScgdXfEaXhFanwrdNlfHhD5e7v69Bw
	kibNSC/zp5gNPRn6mJuqJoGpR3nlYD/TQUY6pvv7dgpONXGizd7chTN5yL3l9Ze6njYxF0Ce5xr
	epZHK/6Hi3SwmBmJEorbQzrIvJFxRYi6fF/CxKCmMnWMt0VWq2bBeTXP5RakMiyEaGe84
X-Gm-Gg: AZFdTZc0ovDU4ruE7Jivx0jOS50vJptlhR6VMEcTsSIgv4MtUS89LDC/051ffSDqCtF
	b3cNEGCcKc4pS36rJLmFKW6i01yz8T8ktJm8QGIya3sXhX+J/L+yAzneUuYqyc+1Tua/HJALwif
	P0XLAzmfHetMYAQYrQEydNVMApyXqXFyO8GsV6xkyEeflLew5Fk3PkiyZ/aIXtXU8HLsjDVwOhe
	vNXvayoYaCw3uFrov7IaJ2sPyXRLJGtKuOmWuRJSxOK1VwiCnpZkfpDFcAgE2TRuDupg/eW+fYa
	fP5pBPuzSYff42W/5VdithrvbdD+vuqIiDvwzBwhUlRPq3ORUWwZWLsvzqXgLzsWK19LAUFAxle
	ylpy4+tY2CCHR+7dXOAd11NqAHRw7nE5nyngxkNdBA6bkv+8BUfFyQ/sSQGgovRXIjGa02g==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr26831936e0c.0.1796225235591;
        Wed, 02 Dec 2026 07:27:15 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr26831885e0c.0.1796225235057;
        Wed, 02 Dec 2026 07:27:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66674sm1363063066b.15.2026.12.02.07.27.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:27:14 -0800 (PST)
Message-ID: <ea2b85e2-5fb5-4fc8-8395-34be9ef2c9fd@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:27:13 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: qcom: smsm: Don't log an error for hosts without a
 mailbox
To: Alexandre Rapaille <arapaille@atlr-engineering.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261126-smsm-null-mbox-v1-1-f6c6dcc2a3bf@atlr-engineering.com>
 <b10691b7-d191-4067-ab8d-bbab2885a7d1@oss.qualcomm.com>
 <VE1PR06MB7086AF2704E5A68CBC5FBE55854D2@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <VE1PR06MB7086AF2704E5A68CBC5FBE55854D2@VE1PR06MB7086.eurprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXwXQiFARsUgBu
 3ZL6nkeqXo2Fi0P38256MH1xCpz4H+l+iKjB8dm4bkHVOhK9DDjfa8W3vluJCNp870xHFe9+h+E
 7GaDnhEOfQwW27HSHzZgGuyBIjsss7kcvpAvyNaGePTvUQBKbSlbs72Gn/ok7HqbympCxDd20Vw
 P3jFdu3w9ROaby3hKHrDjSr68PkZehY+Nkr482twJBY+L4rIzIApoaor+5DTbrvJhe0qwCzARB0
 c+e1ouDS7YLpfjWWiP3plILhIueWhNfZjqSD0tRV7DoB5bwe5i8MEUtEu3wdANqrzCw9yMTtiu+
 YAr9MJ9OyrykZ1DP0ottbWTjkqbXBqb4yY0YP6fEJOJRcZRTuYRqS7QPVZkfhuBo6XZcPWE3Bi6
 fKczzfi65gls/vNDI42FAUwrYUzmBO/IncyziFzNoUkcVAmJrw5M/2kGbmmFL6U3Avb4MEs0ykb
 yajZtNPWOaahCBHjhYA==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1038d4 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=XMSTA4cEnml55mtAk4wA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: Ws25ll97zVQsuBwOST8dKPwXGQm9TMI-
X-Proofpoint-ORIG-GUID: Ws25ll97zVQsuBwOST8dKPwXGQm9TMI-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX90ZIkfL26qQG
 bZRA747o6xEmoarptDHPCcg68sMAIn5Q2DYJ1lBhRMuMvE95BuSQFYUIVtSB2nW37PMog0OGgec
 T1HS+ciPom0I1A3V7n9vxszugbGQGfg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

On 12/1/26 6:13 PM, Alexandre Rapaille wrote:
>>> +    /* Hosts without a mailbox have a null or no entry: fall back quietly */
>>> +    ret = of_parse_phandle_with_args(smsm->dev->of_node, "mboxes", "#mbox-cells",
>>> +                                     host_id, &args);
>>> +    if (ret)
>>> +            return ret;
>>> +    of_node_put(args.np);
>>>
>>>      host->mbox_chan = mbox_request_channel(&smsm->mbox_client, host_id);
>>
>> Would the above returning -ENOENT not mean the same?
> 
> It does, mbox_request_channel() returns the same -ENOENT. But it calls
> dev_err() before returning, so by the time smsm sees the error the line
> is already in the log:
> 
>         ret = fwnode_property_get_reference_args(fwnode, "mboxes", "#mbox-cells",
>                                                  0, index, &fwspec);
>         if (ret) {
>                 dev_err(dev, "%s: can't parse \"%s\" property\n", __func__, "mboxes");
>                 return ERR_PTR(ret);
>         }
> 
> The other option is to make that dev_err() quiet for -ENOENT in the
> mailbox core. That changes it for every client, so I kept the check in
> smsm. I can do it in the core instead if you prefer.

I think something like an _optional variant in the mbox core
would make sense here

Konrad
