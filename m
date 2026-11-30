Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042006;
	b=T9sh41FNYcA0wshmTBq5IFcQP54/b7UGTFsiCA4bjTt6Dl9RFH6Z5Rt7tG3KlT6+qZOX
	 p+4K+rAi6C5V+CdNUXuMB9kwnXdO7s+41zBuYdH6hivEqsoNZXKR2e6NGwFg0dfTt4vA/
	 fVSGEN2zByPEJJr9y8/hDgDfm6gFOZWQVZCraYKVZ0N/M9IRr6ZNeweZcLfEMNFXgCkAV
	 1GvLwxEAiYll2Ep+U+xApdxcHotkyku5XeGeuKhzO2eQktEuS7bgvWbUkqW/fzf2WTbkR
	 aFUwuUMuWxiYYXahIEJvdl8mNjdMbK/O6LC3T6Sf7AIvwpnQiaJBBAMr7k4fn9TQMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=;
	b=CIzDxH9kgnGsF5UDKRbURHwYpV5tfnJSmzB05jEGdIZ+KnFiCcZ/Z6x4fjI9VT0kDKqk
	 oeRLPxH7YtUkh2aPYFqQ0Ow3GN4ym6UIFkvb4zi4Lp5ljrn0PuQmwmYf4V9Tr+PNz2Zxh
	 uDn9+ftKRkH+kurvj+xEs8i8t7hnS0LuGo3KbNQAHECu+EgcDN7Bu8vAI1V1wp0UAAVFc
	 uQiBXoNCHYhquFmjcHazx29NbzPU3Dv+3l/viYlXLHINffO7Q1fV6EAL0UkpUiQzarzsf
	 zeMjagMscQe7MdWkUdNionQHfQsKzKExQLgiEW5zl//IZWI8qApNqm/tLGSgl1tDjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqDQSwIE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NGGz9Y7R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0A6606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqDQSwIE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NGGz9Y7R
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4b1R3431571
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=; b=gqDQSwIEUn0swTWE
	ZBTFaEVGAOWRe+28pOOxSnwlS9uqsOPCyvPxlh8xOk3FghMHmqw5O+zrcu2RxHsM
	pm+2udmMhfsOECfAKFhpMlBnumIGglrhVeXQYSdRxmLnOn4iw01LRgd5xhStXPso
	p7ON17lc9G3f7sEnpPn0Vzfv10X6FIPJA+8rvxwMnXJN9TqSJw2Zvnx8QbvwSTlp
	ICzuf7n7RYtbITbqB8LvVw9GKt9Gfw/kvZGJrlMFB3k9C0uReVLtGJnnc0ayAohg
	tbrR8iMzZJRpXIj9f10yC+d0haqM+33HPEFaCiDsdvcbSO9jFIlAQaXhdTYfYRnB
	YsKYFA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygakq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495f7e03b9so94015385a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042005; x=1796646805; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=;
        b=NGGz9Y7RZu0SwlASdubUQhfLSPuFVqHq08ORZTso7OOjUT3ywHp3yKw1ejsT5wmE85
         1taMBYOkuUDxzjzzV1c06TDO/MjqVf9OZD0oCGueqbs1pLVjqRSgX9Mtg12D92ngg7QS
         0wj6FRWiy252/wf+PihxUTvkP0Kb9Kw0BG2naSfwHulh4b5VT1aLdH4yzNHb2ziAy/jk
         Lah6Fm3B+2AFuGLfpvLijmgDZDSInY0RyW4kaR0Pn5XS0PNft9gbdMsLob1K2pATRGkJ
         eqln0kt9lsVCSWCAC/BBRpk93vbn5iIXzxp3TGBejwUQJ7BF/VjrUEAA8JB184ybTZRh
         Lg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042005; x=1796646805;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9r+pEKheTVPAL2ZSiYFc+t0ITu42Fthp95gmknUdt4E=;
        b=YCWY18opL2/wVQIW59P8LJubhcjOvZE8KrKQqkb/TupzdoGPJilQkiDngnjNOop5Hd
         L2cqfV0QGaX7+HAc2rQlFERhAtg5G2ksNQxnjwTWzZmjebqIhaSlox39m6BxU30I9fZx
         YHsHg2Xq5LskBzPbAU8x/SiBZzgM8QBsi9xmpxufERnOlgB/qkCac3WFgw+1PFu/fWcc
         3jTseZ5kuqQsPh3Y8bvjw9krk1HXgSZqIrp17pgYA5yRh6b9TesvWkz6NyEoQHlMarxJ
         MEye+4mqjnjBLCGOC569dr1NILQh2uhznvn7YOF5KPxCGZ10EpQHYFKR56SW2uy4eRW3
         YQfA==
X-Gm-Message-State: APuU4Z8NBI+/ybv3mMbTNuJIgYqDIPUd8Y0xYznnL37Ji3+ZP0khCwgo
	QMMO/OXsm0Ba0zEr6Bj1eUzKtVl1IRNFk9+UjQeStc6lzk2o35cecnXwy//H9+I7DX4f6qABEl8
	IC7x9XEcTvVomKDVpUT/y08RyV3cMPi5laWgGx480YNfMy9Jk773YITzamjcGQjxMsUKk
X-Gm-Gg: AZFdTZem/B4aVnEKaGr4XIGT4TcIYqQyc7cULG8EtEyoyqzkT4dRa4yn6pDuWk4MUFV
	EFNXqpNUGdBeoMcrka4237TDy+nx/xk8NSpMC2JmqcULz0eLOCrIDeBeR4JkEuBCHLiFWbQ0NV5
	sppBvqPltyjzrEmqUnPkB/LJhjkTGOpI1hm/U8a74iWRnQDsuP/ydlApmfbGOvbB5PBGnpN1a1e
	fd6vGCT8jzkz5YZHNlyTGEzXyrJ42y1HTfYEJg3WOZ4CgqAKe/3fF1OF9eAKIJ7y/ZHX4Eo1thT
	4h7NOha9egl+wy95LStGgjmm+Qir2uDKtzIwSTZahdiD72ZLfFd14qP08OT28KFbYPDb4Pm57bu
	IQ5BPHx9hs/fnR0j4mYke/TDp8I0+/bqDsE1e8oqW8uQQUf/ByurrdY5ySD5Q/sNVEIsD8Og=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5544673285a.3.1796042004777;
        Mon, 30 Nov 2026 04:33:24 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5544669785a.3.1796042004270;
        Mon, 30 Nov 2026 04:33:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba7b9570e9sm12577385a12.36.2026.11.30.04.33.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:33:23 -0800 (PST)
Message-ID: <8ed56fbb-525d-4948-84cc-cde5196871da@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:33:20 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-1-3ee862fec57a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-wlan-bt-v2-1-3ee862fec57a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX+EhxLZwGNIfU
 qqBxtw97GNFMr8qZpQKXyPqsupCxxkBlYoxFQz1JVMEYVq0EWqESPXkdMlRw4I5XLEhbz9SzEkr
 V2+yXGWUNnphxt6op6d8NcqXsZ5niJEDdYVElghTA4wuc2ktdC3K8fiXGmQgQeKL/H9InFopQGl
 ivyswEf1ZqEH9icY9gteg16NpZRTu+/eqr9f6ZragIKUBYH/BdjWnWjGVg3Q63f0QW+V25E+L2d
 //18qlVGNISlYEsYExi0bipkwRz6Iwcd2OIm41Ix+m3TNbtsieHXRoeORXu+rfyhxHObRJsFmKN
 3DsdUiTgacz+E4rdAi1cIle0CsrbLfvNY9yMY9vU3gjyt6/jXsOgEy8bk5toB6sokp7cYc5KN4J
 EM0NTOR+cmusln08pW00zK/9k84KcD8SsFzZXROInUm1z7ZC7WV6T4q7llhqC7YLTTjV99bF+V5
 foJEDJd7N9t+uO1vSUw==
X-Proofpoint-ORIG-GUID: Etni_4q_qqBhr5Ub5CG29wXPWy9e5nNJ
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d6d15 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QnvI2x9H6gc__PVX6ZAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXwQ0Fvte+kPcr
 pT4ykQ7j9egrrKdW2w8/HPELGpufWR1OHtkfXlu0iFhhwfSvizmA1xKIKswt0JbSCZ4LiN33pKh
 b6SFyBbe8uO00SJVHRbGlYWojSkfD9Y=
X-Proofpoint-GUID: Etni_4q_qqBhr5Ub5CG29wXPWy9e5nNJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

On 11/25/26 11:02 AM, Yijie Yang wrote:
> Enable WCN785x Wi-Fi on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

[...]


> +	wlan_en: wlan-en-state {
> +		pins = "gpio7";
> +		function = "normal";
> +		input-disable;
> +		output-enable;
> +		output-low;

Drop output-low, the driver already sets the output state

Konrad
