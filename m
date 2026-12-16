Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425838;
	b=c1IyWpqiw4cZbkv3KfGvCDJO5a6TK1OH8AcydLI/T03f0PimDkclEFUYmQByKvKiTnF2
	 i2ph9bvXzeiZZt4hW2U1bXfseg6lzJrxgRHwR1MapDXjOocnUxgNNW4++6CjTk3/nFf59
	 LrJyrkqxdXPBtmV0rAS3msuotbhGVBHFJ1RzqVDHQu6uT1OoyjIZLwi+eYpkwnRUbASre
	 dJgVYE8t9qk4+Ssne+V3HdSCuUK7km6kGU4JxQ8SNaY2R9QtaNpO3FA95G0eRwRNuSW0J
	 IRj/wf/r3SJWR0igdczkqpDxVSj2A3128NgH/4Rk4n8qt30vS2hvzly1KePYDCUczLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
	b=KttdXzgxOyfZ8SYD7qhbtuvyzhl6kETQY+wnAhMbvPraFzOwog3LxWUYPiHvAissJd3I
	 FezWxXuXq1MK7vujCvLvlQ1HiC1Lx5czdyaksYqa9w/fL6+/6L7Od7kG9DNxqXqIIKsmW
	 Gjju1LnphildgNoywU1LMGk8TdhjBqhfVwdU45Pzo+NSke/jfco/1SRjfSbR8cdtFWrU8
	 /Wms7UCYD8HloV1e9D+bzuVXNBR+xxYYurg4KMw/mCDNj4bwvVk5rpHshHwOwP2htsWMs
	 W+Xd/n8mPlpKs590zk7x2PnFOH8cMt7tGcJl6gjGks7P7MZzBFWJy9RxcaWRXgnKDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EQf/6wQe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5D0epiW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3428C606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3428C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQf/6wQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5D0epiW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEmH2331009
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=; b=EQf/6wQeu9YzuThf
	WGSi+SthzWR11jb7jsxKr4Oqw2snzBgOFiMCQ7Z3fI4ooBkX4jb2J8OdEn9aGYby
	iIAQgyPBzfau8Y7zLubEzRaAAexM/0HstXuFUjZNzyMRaP94lWGEwEgqsNhncrMe
	zd+3ffL621U9kbdRu90h6lDGsYuXNCBKp4jZj7H3HLxBEqj434PzorhfA8/Qmj79
	Yw/71APS4lTn/Ixu4DaTavS+vHQI5khB4TEFtLZW9uR50rK6UKdB2ad/Y++EaENv
	OTfDAbHNUpqvi2pR+D3zc83tDpYVqF1JpGMw8euaYXt75x3yJ1v1aPaNNqRdEV2z
	1z0ZlQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53uke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ea8072fc6so1480271cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425836; x=1798030636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=Z5D0epiWcmgkIsljrGlKj26gQBAoMvg2E9+RgETPC6ct0vrbMrgPQSf8Gnl1RPRCVG
         fPsK3uJNNYmo38fSNXNGJeVVG/Zb+RDV8Ai5D+dOEFzPiPPbgF0zE2I0auRvZ/ao4ujl
         X4UrO6T4MNTiNekmXHVNcBShFKhocVBgxRHAiNKQTS9JQqvLySFS0OEcQMoiJXDXwp8P
         agVmfUOm1YPgsbIZEes3if8J/3JbXudPHMC5AiPaum8/twgYpNtQRP8wc77M81NJ8gUR
         Ph5XiEpEJiIm+inxo5RflvpMOHjL8YcKDREe+Nl3w2F4f9/KvqEkhs8bvcJxFodBYmQR
         xwjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425836; x=1798030636;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=RkWoYmAqdbUGfr8DOCb0oEoEaeQkDlpF6tiNTDMPe5uquT/aZ0CpWC+pYwlObSWVnA
         al7XmWPttgH3DlTGYYV/PHRaQpBNiAQ3wvJg8xLenuDi0O4k0la2UID6OnhlU822YC9z
         JfyRF2OgcttT971R1s/CDxS8jfpvhuP108XSq8zHH7Rgo3z3wGFBeU41G1mTNKVlTllr
         HHE+KTkpL7/hV+5cb6Lzvqq1D22IiiEKsaNf1geGZEo2LAObi7yzZkmnzcXUsiLO3no0
         YRYCsmAh/82wnqEWF0BzF3Gc057wuVs1bxlGcky7k8YamSCgEbhVBYs0bVKfWgRgnnyL
         TObA==
X-Gm-Message-State: AB4q+uF/sfgvU26qLmMjnsf7SDgiW83BZPYCbxfx6ZDuOdrowE/yKKb+
	8K2o7/ECK3lNmo9yaOlm4NcS/+3LpITgO198D0pZSPgFs+r5o1iFQ9kTgBpcpanzjnYtq/N2csh
	TnStHth88xYSQakplfEkDAOdpkfy6swe3oNgMKDKe6UaD1PfjxIuk7t0TKW5zjJpCV4lW
X-Gm-Gg: AZFdTZfZa4aBMXIPRf92AiBf4O5T0lGMUW7T+HxZ6TZw/vo3MUk49wTYIcYGeL+GpdH
	APRK69eGwmyKPiM+VjjzNYEn/+Buuv00XfVW+0Rrhv4ECCsh1pleY+1/4uX+8GT8bKyiQWtf7lk
	/LMSE3K1wYnqxs8fnBHTnr7oth2gvvHfRUgLE5nq1q9kMDsjVIcz7d9NIkFInOBDWZnoOEV4IxL
	vfM19dIHviAO/BRXiOoA9Qe1xK1IthO5tFf1Zk6cjrX5Z6F2tVbxfK1J0lGDgfmrMo+2wofrsme
	czIxkRteC46g5vjY8HmJeyWFVzrdIjinI2rEGf0XyX8JA4JU1PIJEEteuIS29SgkMURXEaUcWPJ
	KmgtNkt7KoqeYR8OQuVXdqhEElI2rjzXut6OonN6BmhT1J9k8z4RxTuj/m53K2qnwIMoyXVvtYY
	CL7tPqMQ==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43909281cf.3.1797425836559;
        Wed, 16 Dec 2026 04:57:16 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43908751cf.3.1797425835924;
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm75544266b.36.2026.12.16.04.57.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Message-ID: <1f9b4fba-d815-4641-ac3e-8fcc0ad8ff6e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:57:11 +0100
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
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OAre5FXD7gSyXeIo2MhYBmrdBzSLmnpn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXxBpFtlGODyM5
 FNsKQUGrxjmTyMILDynnluQt1SzX4JdKlT6LV//DtoJnWqxZel1LbqapnfI/QnnsX9nPOxzOK9p
 yLQWbd+7iMuBGDErP9zGm5wEMAf+bUw=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228aad cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NEAV23lmAAAA:8 a=Knk3v0qlAAAA:8 a=dlmhaOwlAAAA:8 a=EUspDBNiAAAA:8
 a=QV5Qga-_acwlNs7XDmoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=L2g3GqtBoyQv0ocsUjqh:22 a=y4cfut4LVr_MrANMpYTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXyeGLewwJ3TR+
 Jp2JFm4yDWkG46Elz/3duAxvp2cbUYvKeJu3OKyhZaSQfo1RfcJIFGQXdwQvHWuan3LcVGu4gFv
 JADgoO1qcgbMTDU3fuZFEKZb0PB71PEFCyhzUemKulW231YwZjUHVTw6ToJ4AxieiioimqUZxK2
 pW/fCqbogvFQvc+vClHeC3PfGxVo8ou0BLJ86f2CzcLZwUdw45UzK5Ql7pFp5CfE+G/T5l8WYp1
 ASDRxQHMZzqJX5cZRLrj+qaq9kbsmCOFYKWFbqO+KORDRQcashJLQarhYEgLzggrp7yOPYl3NAv
 jUOtUXwkLZ7COc/YFKT0vPXOimYt9FYBpDeVl6H3YYw3itgr/h+uF5OnVrl6MsoOpZ7zBvk5qzl
 nLlQrslxNeWkDEY2EirFkeFKJMIEcK5AfUVxgzNeDehpR7IWtI1495bxwQ+g80PzRZXIueo6tGS
 +eGQZ00vQbkwCbEG4hQ==
X-Proofpoint-ORIG-GUID: OAre5FXD7gSyXeIo2MhYBmrdBzSLmnpn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
> 
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.
> 
> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc node")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>
> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
