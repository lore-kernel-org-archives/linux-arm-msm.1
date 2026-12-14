Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261150;
	b=mTcDJLVvDZbkd/B0KeVrSK9er0R2uF96uJbEqf+Z86Vhkrq0Yiygq+pHavRdFAT1gMqO
	 fUoFcfxUHFNSicKgpXjWPSokTgTX6OrwdH8hMaWxpJNxvemOc2WIkGStmhkwT3X90yPiQ
	 P6xsJUrml2mAUdZSSyb+I1JTqnNhXGbViOf6/zMskVtjpX2x7N9sdr4f/XEhAP3ZfdHxs
	 m76y/0oqlEvxjzQjYTBhpqwOnvT3QejhH8ncVAuJM4RXXpfrVr9GEoPNNSQuZoSksqQQN
	 ppvho+Trf1pdU+k7i+H9G1s2jyxoRJwzr5ydCzhGwlvfEEAWQ6CSWwVeCrsjzWiYp7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261150;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
	b=yLdIsZtwqfeX8cmtWw6OovmQX4C/pLmX97RYBTatBO7XtcnSwErUvUTOQdz3keNm0YF1
	 7dG96XVJ1wVEVXZQjXIKKkLsqN7DScn+WoojQ5Mqh9WNv10tgohnRJGiwBp7T62XwBR/d
	 oNpG7ZO/tq15khUcGZz6fU8DgG0BZEdcOEMcPIJl0EQN1Z1J47hCTcQ13+zDkXPiN/qVU
	 Lw11JSwVXnMhbRn+MFcNBlMM5Up9btqyl7jLrX8AH34Y/C9ODs7dYtzIRDcHul73Rmt+e
	 hgCTiiC50JgG4dy30Ou2ax/+bUv4WH55aTCmAeeBtvWkHU6dPYcKji0l7lD8NqvFvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2aWqwKU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H90vWSJ5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1BD606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1BD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2aWqwKU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H90vWSJ5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkSIc063997
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=; b=h2aWqwKUM2G2rvgT
	+SdgR4fmEyFwsJUQEFpxgVayJw2x4HeRVjmlg3A1E0zyi6u5hmxJobmmE/kLjMHe
	QSCgtSJw/eN2Z2YPxVt8EifqLaCmDFnT9inVyn9enMUM2tGogkNgvxpuEvbFw8Xr
	Y0Mxt3PRIt3EUp41YewVdYewdNU48pk4SLG7Kh17A/EPiHkYsAt1ZXycimcNvFOD
	/F3GXutQw6+D9E21I9u9t9VBVWGAkhFDvxTys5UhZ88ufTPMPWZNYgDntc2pewTQ
	QdUyY+dX5zNEN8Uy733OWWrtDikMXbrtZqWFYAVhPSpmSmRGxgvGjnxT667iBWk2
	0F68bA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch2em-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:12:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b036d5778so15767185a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261148; x=1797865948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
        b=H90vWSJ5N3bM57ZGz3VsKWYs3G9gq6F2Jrg3hIOpu3WSnADTpHkFUrZt0srBWwIN7v
         zzwocLX2uBEN0dXXE5naB8R1Nk7uD8k32wd9N4YD07g5kvdOvSwJYPLMqr8iWuByYG+A
         XXVfpbxJ09He/ZJZrnGhwWMLQsN8/TdMHgqiXL1snAT2b1L/EVt7a6k1HuvG6ic5ccMK
         wuEymhHwFZFWYJiQM7ZDx+kYVKxqY3+pCNdAngd2yqrqpP38WaiWDka7NqicohXkxok+
         AxzQFqrkVJHOuzpUqSVkDhc88Fi3psojBRpWXHr+eW6xrq+LJkYr0T+qHOvrBxesDqZ2
         U8DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261148; x=1797865948;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/38p5Ax8aszB7ZMH8rrTHeO8AV3QKgT8BEdUJTQ/Fc=;
        b=jHYsTy2i97dg4sysZcgpFmqnGF03OWAXkmnfQ2QoUMQUJ4pUqOmhkzSXYQzt3OSt+H
         lnZ87XU1pGAoi9Eo2fBgnOoC+lzF/WytryDx2RttpRAjEGM/BlxGrFxOydNPTFNTzJYk
         3dEhBNUpnvCHegCUtAMhcF6Z/j9D3RPEJEHF+IBVtVdKC12j5fE5OFRmV9O6JkSDlTYp
         +7vXsfprYD8pPJGlJy68MAHnak2tcYXrMCNw5U1VQ6Zoigi5qM5cZGKLUoK2SQmYbiOz
         3SwZJEwexYnp8zK+xuedvWB/aU7crK54cT65S5I9TCQaVouH519rq+dk1AMOZ3WDIKsR
         aOVg==
X-Gm-Message-State: APuU4Z/JnYR9KD0Zwr0joa1V42qJfxapwLJy0kHHCYWkOhWIIoMyLENc
	Xi6K3JJQBx7saIqPhjd1OSRSUrg8HifstWzXmJQMG/luj1YcJaZJ3mn2zsEgYdDlRdj5gBrC7cd
	mXAgExr/YsnITXCE5LNoY2Q6zzrARWEJ6OncpGrXbnM1GU0s1+9TV1sdX/wo6DJKQF8Hj
X-Gm-Gg: AZFdTZc1icaWbNnGn3nXlgDTC/ApzDCanmiuRnNNO7AhI/0a2Mui1BrOg7bnYzFrX8r
	oBCQFQjtDd+yeyETDQxS8m6PhDPb6Rwu615dwkLa1xvqFZSfLbqkffjNa4YCmQNBv1QkDsXXMgw
	5d+abfCKuwa6XusQTfVBTQL6pLMB8XDkJrLPuBlB+btRCXrp+bPFvAqLafoKzEP2UafyDZ78IOc
	AkPOufyTK5ddV+8o6R52K3BTEPqSGC5+5gWsg8LieinuXL+G+30icolc5CqYwtzaa81BWN1aomD
	8hRn0F0IsTA9l5TEnuIYlZjN8/eQcbNn59vyz7nNLotJL3BJKec46vj21Gl1MU3HgmNdNV/BZUy
	cPFBp58oRs8llgIVyiI5jvu87GNnMxhxruubDqHMqBxJtgucEL1EjamfR57D4O76fkn0wtfA=
X-Received: by 2002:a05:620a:538a:20b0:949:436e:45f1 with SMTP id af79cd13be357-94af840e730mr1334684685a.0.1797261147681;
        Mon, 14 Dec 2026 07:12:27 -0800 (PST)
X-Received: by 2002:a05:620a:538a:20b0:949:436e:45f1 with SMTP id af79cd13be357-94af840e730mr1334681285a.0.1797261147154;
        Mon, 14 Dec 2026 07:12:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm2304249a12.31.2026.12.14.07.12.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:12:25 -0800 (PST)
Message-ID: <baad6ebb-6bc1-4d15-809d-680ddde9ce93@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:12:22 +0100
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
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Suyuan Wang <shyckless@gmail.com>, ulfh@kernel.org,
        adrian.hunter@intel.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261127163447.238-1-shyckless@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: oUobqL-mgK5vLWd-ZPQFKvjvLiReW2d6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX4b3b4zpfcBDS
 mvX1S5VfN3H2AmGM9Ny04d2LQmGPTQt6joiNOZLT51xxv3wCr7DykMZoRh5WRWSCD3EswsYxmc6
 DOVUVFy6v+WwfIyjgJzb+KK2GaFrs7mG3AdTJNFzJJ5JO9cu1mDq/nTKdv9mDRY9U5gf/Sa/P2t
 Vmjbq7yEtmVqTt7ozCBhSxj6vO3ZQZHUNlopyqyuDj5D17uJZausbyxVOA7bUzsJXghomEsT02R
 42huBy10wPRWFGZugauNux2O3TR4VlV28FEFEcpoPM4cI3F6+mSTu4yFHQsUN4Aw6O3wmOvBziF
 Tc1ZFZNBT7UpDaVlWxDM4+LjwIxuP7cHW2UD4inZzB99O3HprYKYdiWNM3CGIJO5RvhtOq5z+uH
 0nJg/s8EDoeJL/2t8L3ZYSFlFxEm7748MDzf2cxuEqxArgtdh5d3j0fbZBA9hc4xe8QfjVx/Kus
 6ytdaStAH/XmE9VBSCQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20075c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=SK9qz8axB9l6T8HXXM4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: oUobqL-mgK5vLWd-ZPQFKvjvLiReW2d6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX4cjL5N5RFHR4
 Mh3kTKFT//FtvoeCLg2eQgu5tSNU7Z0z23CbjuYzNa4jJyXSQTS4Gv1czi6AHI/hztiiqw1PTT5
 Pu/UzW4p7MLOjR4ffd4KakjQ0l2brrU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

On 11/27/26 5:34 PM, Suyuan Wang wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
> 
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
> 
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---

Sashiko has a number of concerns

Konrad
