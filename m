Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503585;
	b=F/0Ua8Y/EZ35VGHWuhi5L9Fj9aN5wXBCc3T1MdPm00AD385BfYHfqXrS5cBsaf8Emuqa
	 RMkbUBPD5+LboISmah7MtR3Vdp/SUS+eRJ09AXYfnJf18mM42HeXYKVrpkkjue0UTKHx5
	 d/RIHkei2iGPEaJeROEdCkHfVqnMcXP8FAXGxr9owh9LnBTP+WGcymw61yxLksbkaxElM
	 hgJ3gBTEVm4CujyGkakS30hjIgIocrkyyCmMtxvaq+XjihL3uyERdPr07Wfeq2LwmdHTp
	 glXh+VPe1hquNzYQkpBEA1pA7/uTGUjXmgWiW/IcMezEVyXAWyEMXhznjFCEyt3jaBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
	b=q7AIAQ6zXD7XIvjMz5rlpQRG6itrqyQZayHfyr2lhch13QCyRdjbBXak8sqnnbb3gFVJ
	 ZpDvH7zgCwIs1r/mpSyAqTdUiyP6im6g0Cr1TwMIA7x2S/ISWlHEbI4sVxjBUWACDLTjn
	 jgtVmM5/DC5jaToZLCVYfHDI4yKpFDO6iEqQrib9xu20X6jsQNjcf6rxXt/u+4ov96AP9
	 GcK6AJzqiGIDWw9TYEatdF2xMr8jKlyWkjxB4ptKG+HtABmz9D3USk/Q0sdspjaGMMOKB
	 5yQ/uAj2+QNDT6gIASZ7cLZvqVc+GtzaZwckIAy6LgGN8oXwgCLlepSNPCa3o3DztpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611FD606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4sXpNLw
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NGV1173008
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=UTNL5h7sbAKX7C2c
	zHbRz/gBZvH60TKqwH6tQBGM6nigx8ncCWRtNkZoe5qRC6ysruGy6E5kfkG5fGe2
	BFKtmvSvE09mNgGcYywdg9WEUsHb6gTTZHwJZCAuXoz7oAocWGTsaSdWZkT15ZY2
	oSw58U6Bq1Ustt3OPjE0RGQ8f668qNv7We0qM2zFTfa6IX2yZp1nbvwoKCiP26U1
	lo05lR9JtyeEUs7nzQBt2RBf38/fUTF2AZXToo9DpsbBhdvgrN2k1r122xpUh6dB
	ttg/ty/Kw4OXVZhmRIdc+E762nL5JaITiRqinNhx22/T/nSFRbSovaSxYo2zRpS9
	9ehWrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rqjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:33:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso14737685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503584; x=1798108384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=h4sXpNLwTrq6gmOW3QWILGIBfhq5tYDr7P1ioafMxEuRRs2lQsVL1J9LPYPy5IXRbT
         8rnaAytjbUtgLsCi8ANuBY/6LhRXnLNnchl0dBZi3Ao16HckmJUAOvE5zrAud6KZOzC5
         BpQm5G4iueNckhnMQgsPMbivPluyOrX9eOFFPJeoGdS4g0jmjN3uO6t49xD8ZDuSAphi
         UdoZ3eob/PiklRxxGeVl9xnJhbKtBP+44c2EVYYgC8/YWBm1H4XuhCysejH02o6aoXdJ
         kWglQ0HpdovkXi47oDVgGCxFIyY48zpNuAn75mwOqBX73koa1BEGrL2z8KddOOYKbbND
         MzHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503584; x=1798108384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=g+lSHfhcCY/dTw6hdY+45o9mT6lfHhs+x8KnnFxxmAe5w3HRoteqWFG8bBeKldNaU2
         ExqK60ah9R+9OH2uHAYSCSVXtfdaVoXCwQ8yuetWyKnWCiU4Brfb+TsCXZ7DVAyfVF+c
         z3YXMgGjmBMkLPhQequyAQ0+JOAZAjGlnB4SIeKzdTngJO84gxyap6n2bC7J1Z3Alovt
         0/wU1Rvin1XJ2sF+kR7BJSrNSbBPQBJS3iM/ATOB4pK1/SK+tyfXfCPMHTzte57BZOgF
         dnE5SsHyfhmg28Nh0GA4b8ukdVLSrW6nx2GTk+FzsLZZNxFy6APMYYsdLp8jERSiw24Y
         ltWQ==
X-Forwarded-Encrypted: i=1; AL+hErHnOhnrKlt+/debcWUEIqWYtOf2eAWGWNT6H7P8MMqrwAKMnGIF6XNmAc1VtUMI9nAvWzH/4/spwos7BS34@vger.kernel.org
X-Gm-Message-State: AB4q+uH5fjzS29B3gbt2zWKXcXWim7zyS4XcH2NjlKfkwvLCMSu1PHOV
	dFFokIOXOKHArfWn2chmAsQV6IscxdR8H0YvH6eug0gwbvyRTczGFvF6VHOxYeIIa9sFPq1oHmX
	hp/jqOO4A4XBDrXtmgM0tWcKPr4ySIjLivcNnQgwnyjBTv80jYmxJff9uHsKq4+crY0MJ
X-Gm-Gg: AZFdTZfZ6+2pdEtTVN5ONWU4LzrsqLMG/Yi2w/3YPIVL1C/NtlCKRsIY+fj+0b2DbI6
	A7J5tbjnssu82PFVJ+2drAriBrOnogwGDHE1L0kAAZOo0RxH+BpkE8y0he6nYnViK5CP7w07nOH
	n8UYPCS+Lolxa3bWF9ufpo3N1KiBIf5B5GKbbjkNqQIZ2rohlhqgJ+eWyDrfBFL7HIAqN8L2GlT
	IhDS7F+ysbNrNposnjf6hKSnt7Jijbuhw/m0rXOZRhbiZV3GUkdF75uYio44wdEeHvgij7WAPvw
	UAqiY+aQrCNBs0jcjgTSVP09o+pxzjpGoPEGeU04dwas0FHCCaMWplzPnRRWq2SH8wL3MEnVno8
	XprYwhsugqWhnlDAdn6zx77wpT7fTc1HwarvhF0uuYWDlAgTmQFvkv2fKO7NmmO04xNjvR2YiuG
	TEV5Egsw==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200712085a.6.1797503583711;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200709685a.6.1797503583276;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm2807363a12.29.2026.12.17.02.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <0d1d65b1-c9dc-4882-9e69-fa799645c4e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:32:55 +0100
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
Subject: Re: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uT5uKVvtyC_Y1PIaNK-mh97nTEGMMyk_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfXyYtHtKIxDMpq
 kT3g6/vllUF1OJV47ro4Usn0EGIpxawdcuXoj/74/6vA/Nc4DlNDki8450Ie8mvkH531wv/3Od4
 +eSFYjDvtjZFYBnzl507LtMbA9KoqMg=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23ba60 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=oDnw5ChOTzSnzWG-7g0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX/e8vL77XUqNu
 8GKCs5JA4CJ5/yRsoRdrXs6kuuBwP95VR+It5f/01M+SGR4Ci6HHgRS+ynWTjE4woef/5WzofzD
 ebkTXXs6n1JbRYO+BlFPvPtjC2h2UoLZeBXQ5DXHIi4s51BJ0BT0P7W/6Q3J5VPBbWj9In4XQPQ
 obpxD/dgzqUYxjKr8oRdpi74YTn8GLWPnD0Y+i8Lx7h2EqJNjyTOhx016GE1fR4uaxuKXsELFOf
 kuEcSJTn080kY0K8EzQqBy5Nt6I/N0eHva102Ro1WvHWsUqGFmtUbW5OVr5kWfJxF/9McTK5gxD
 1Wjjd6EcyqZwuXU14822E+qzBC/NEvrLJOIyVXf0PhEVD5+K6EfLA7LNbkhXxLMW/KVTj4PLhIX
 9zClBiLxnI1oAmZPDL2z8qLI1rYL9yj4EHnm6HzNVk8nYjcgbjmxm3lHsZ7GocE9YFqRgKwGO69
 QSONL+ZnKPS49olLP5w==
X-Proofpoint-GUID: uT5uKVvtyC_Y1PIaNK-mh97nTEGMMyk_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

On 12/9/26 8:24 PM, Mukesh Ojha wrote:
> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
> public function, migrate every user to the new PAS context-aware API
> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
> 
> This series migrates every remaining caller of the deprecated APIs
> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
> 
> Requesting the Ack from subsystem owners to get this series merge
> through Bjorn's tree.
> 
> Changes in v4:
>  - Addressed Sasiko comments and added new R-b tags.

Sashiko has a number more comments

Konrad
