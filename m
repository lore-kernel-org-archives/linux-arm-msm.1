Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487371;
	b=3QtX8Sy+5wAqMRELrVAjCOsRgTpuifRXJQXblqC862fuNjsvRJJkWk5py/TE1IkJd/Th
	 VvB87ljSj3AETDCYEhyL+BHw8H293SmF/NesVqKfmdli2bQpa1+eSP34rpP51lVS4sxS7
	 m7cboZ6bmnqyCOiI4PVxP7r8ozB5MDfp0Xiaro4H39WgbjoZv3SxCmU/+NZJu28Dk6LLz
	 OSpJ8WhV2gSQlVOuSdNR8AntjEUr7UqOdrdsdqIFrZmZ/B7ZIuFUMQXcjKDoCdyRDRd5w
	 HnyuK6A50sh3x2C7/2TwcFTaN0YtpHoKtEaT78x8g+gfyy4nBOWCjazuJEqTRROnt0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=;
	b=NNEZkMyFw0GsxpFbCD0ZKKlROyAQQctM7PU6t3OQtZ/KSe9itJeA+pG6ebkUGcqm68Rg
	 fUXjRMICGL4AUvkeodujcw70pzqm7HqSTGlqwlBsxe136chVTF2p2/7VKg5zriRp5JAVJ
	 4jHO4Ykif3JUjp8tNNjZNUTqq7CjfGRBF3NWwD7x9icjtmLxayPcmcCvPwl6GOITRWtbO
	 kXogPcF0G42JfWRN7vX897vMqrhYlBDgd83JlsoCR83zGnJ64pa6X7ryyZvT2+aiRaz2T
	 ZcymjM8pw6GCevh9WQiL2ABhrqA87lN8QFqDWhuB0aLMZ9lJy3b/VyhRiwbpWEC32cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jA8w5iw4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCwpHBPz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ECA606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 19:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88ECA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jA8w5iw4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dCwpHBPz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSFkJxJ343999
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 19:49:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=; b=jA8w5iw4+G/vh3Su
	/WFcet//ogoSnQaawL2rIGu10/DkDsAvVrhVQsYIg8whliMrq/H5NWEjJntQP2CK
	/UqwMqveS1mGCSL5yeykq/eLaw0988q+JxPsmmyVLMbKBJoBwLUXbkDRMBhCeBjg
	3Us4p7k7qZpDFbdELlX6XU7wxs7vI6rZlKquzW6cDOYa1hOhQpzMICp+J7cZYAVz
	IS9Eu84OedHVEYnW4ZjDpp9TzQGCaiGPWixuKx0hM/auG3LFw1wfO0gczrfYiW0j
	sAMOmgVMV8u+/RVePyRatmQXq67CJMZeQmfjNXf2/troeCzswsQUv907ZylPVKHJ
	rDKdsw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junvesh2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 19:49:29 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so1224456985a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 11:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798487368; x=1799092168; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=;
        b=dCwpHBPzrV4hKw7nXd409p0BGfp3btuT9lV0+jYRxpj5yYJlvWpj7EScdEs0n01/zw
         Tgu+aeKp5mhje9LIYpPTbxAFNN6PJ85oCqDHBT3b99c/5ydhqNJIRDSRxDHZtnwhkv8i
         LuH7m4TcjEjN7ObzggM6vejO5Jamfj8KaOgj+XY0GOJvnVel2vgtJNt0v1CMu7j3X1j1
         3IdU3J7NPmsBnPaJZ5cdXmnr/+jS4WZfedLRTgdYUCndqsDRZhW+ndYmHmscIZuwvxoZ
         8qgVk23FVPai3Y/6xey5y/woZs7Ewv3u/1auuQVPgelu77ut9sL1hK0in79ZKqxAFxRX
         Ajcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487368; x=1799092168;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W5MfWjxQZqOKx7GBwajB+8Mfo92KYCMkiL6yFS6SyZo=;
        b=dpfQ6a20Ii98D5JPstwTMKeqzEZO6bmfQC6VAk5lHM1zQ6QJQq+wF9dfworooiV6iN
         kSPz2HipTbBfQzGV022tBk+xn1nz5fECYXxyH7zXEF31VHrAlN3yQ8GgXp3E/28dW8cU
         KpiuSK8oaDaMF6Ou0y2IoeHmBN6FDfacsz+VeNLh4fdLgs7CYbxPQgAfJ/yO39G9472U
         SF/6pHLuHPmoOQHCvZm6j43Ns/Zo6RMWTlelA/HBIg8gfycqwdSWCGJU2V1+e7KF4nVD
         ju4iyvOvbE5U5Av94Fkr8buB42NbfrUnJ+Aw1xefsM3CLXLvI3bhutEpaYhVnLg07wQA
         d02w==
X-Forwarded-Encrypted: i=1; AL+hErGk+I371LQ2whTUM1Sm5EyaTBriEOs8n1PDTO0Rs5cf0w2lgssr0Q0rThLcNXBvr5MF5JC5dLvj4Ze09Ckj@vger.kernel.org
X-Gm-Message-State: AB4q+uGpe8QrZTAdzjLJYdzS8jfQe81/j6rrBQEnQHBJBb0wfJejGYco
	iprq2BtsZFtaJOPL4lo8c4DOL+o6fnSBhQvglrjIoRNPCBtZEnlm71m+KS99So/g4KHG5uiI4ld
	g+OJMQNDYw4BYtdqtDiFkdl8zBx0l3vOM1FC3FJlQ1smaSeKaMSiz5vsVsQm8nnx77Ss7
X-Gm-Gg: AZFdTZdiPanZbnbX0tUhXfYkeS+xr3y74T5BkOCoZcGrTBjRV6AJTBKIsURSTkXs96q
	eOlPKhzVbFuWpl5Q6VtXjsuRCJ/q9YvKzcD4uMSGb/T/wyj1aininUp+Ohqjyr3d+qOn+2za4wc
	bDjptVTjoknttX2oFcrE960BRkqbewJatyr5EHaDJoj0OVpft7HegQoL4rOSUVlKlTbK3OqN0HG
	di9lj+ygp+6qDG1FQ2bKnaoDGf/BI52NMFt0gMZpoIxESSX/R4lZVMTGVGiACMUkWqy8ztamCa+
	s6fh96wPJF99oUzAPxTjmbjdKbKR8Ve76zI4QExaU1lp1mGgUge6JaPV9I54+rXgM8eVQGK8JW1
	Qs09zmG7M7p+adLh3lxOtdrBJMIvmmPgA9gvCitrQ4otk2zEtq0l9QtrbJLccxv6Hqw7N5mbTfm
	d+OwjVhhu+MsMsiE6rRqq4H/vteXgiWz31ARug7/ffyQGmbHmrXKcDYRDQsSyVglBADWdTN0Gt9
	dozMoM=
X-Received: by 2002:a05:620a:458f:b0:949:70ec:7e8e with SMTP id af79cd13be357-9562cab56d8mr3772466885a.54.1798487368614;
        Mon, 28 Dec 2026 11:49:28 -0800 (PST)
X-Received: by 2002:a05:620a:458f:b0:949:70ec:7e8e with SMTP id af79cd13be357-9562cab56d8mr3772462385a.54.1798487368088;
        Mon, 28 Dec 2026 11:49:28 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm231355045e9.3.2026.12.28.11.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:49:27 -0800 (PST)
Date: Mon, 28 Dec 2026 20:49:24 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Message-ID: <azK9RFqQBI94wj5n@tern>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b32bd49 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ASwiW6oGDA8ygWZ01ygA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: R8iymKjfLQCapspt92oGYDJaiHtsSpyl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3NyBTYWx0ZWRfXwnE9+yggQf8m
 UG1s3rjp6XXvYd1/S/NqdYxtbuQb9Ew6xb55dgl0eKouhn7IwMbRhNWElKHmSHjuzqc7YhqGIwK
 HVrsP9LbtJs+uWPi30aAr+6ZTzzSjHKRe21Sv+VUqrBUVmUHG1anfsVXylBPLoBaIjvGUHKps+D
 RrVFnKkeM+LxbF6kXvRVRkphTrU6z7iZRYQNmXvGdYSLBilkIdKa6PpD4wX2d7zIvEUl+Gk0pgt
 K39iG5pT7sO6uoqP/5s9BHLTFfakmvAUefOplOW0h5gSz3poBwVaqtZc4jYlqmzG5csGHSKgonN
 EshXNcH8IEAa5MreqcLuKetdXMP9n7FzJklJn0oof2lyDU0c9PhtEoUwHxjUc7AakEccq3ffUns
 eDp0OYkwqHw0L5jJ/Q+sdiCKMuBn50F2fmNa8BPNhL+VRHCOwDibkzhJkNVIZKgUCBx8wxldwIl
 Sv/S8MLmLnbtoLW+MRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3NyBTYWx0ZWRfX17nrhIzr6Yt/
 vPzVZ0hMyOmZYcMu0Pf/0exTKrwB1Iu3qdMVkqsjRpTb+LRcCwZu1D7U+FjRMczIS2mCt0hF+hd
 PSG+Ln38bvxEaGhsspavctFIV27OO0A=
X-Proofpoint-ORIG-GUID: R8iymKjfLQCapspt92oGYDJaiHtsSpyl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280077

On Mon, Dec 07, 2026 at 01:57:25PM -0600, Bjorn Andersson wrote:
> The programming sequences introduced for v8 doesn't work other than for
> 4-lane 8.1Gbps. For 2-lane 5.4Gbps link training fails and for 2.7 and
> 1.62Gbps PLL lock isn't reached.

I see this on an ASUS Zenbook A14 (UX3407NA), whose internal panel runs
at 2 lanes, 5.4 Gbps. With Debian's 7.4 kernel, link training fails, a
PHY power-on times out (-110), and the panel stays black.

With both patches applied to phy-qcom-edp on that same kernel, the panel
works from the initramfs onwards (1 boot so far). I haven't tested
suspend/resume.

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # ASUS Zenbook A14 (UX3407NA)

As this leaves the panel unusable on 7.4, could the series be queued as a
fix for stable?

Thanks,
- Loïc
