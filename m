Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920492;
	b=RZGtbz0mM+N2vIRKPpcimHXBzQ+ERa8bbeUs7ASBSM0JKQolJTiYyHwbj+HalcDvCb9M
	 oXGeiBsU0WshuXC1gLfIPWL8wjMwZNurGjvp5PYzmHcvgTZP5sC2wTtl1/220olfNtXvq
	 zpvgDWCENQNw+wY5PWif8hcPhJyyRv+AGFLP2QuzKz6dT0CubbsSPBOZqdmtXIedYA1jd
	 7LZW7stxuKHM1OYuxvG0IrdGca7URu8fVZcrXyXwO8+68XHBxkdyWonznSF9tinsCbkhN
	 5NYZZ54FZkq/0sL+9pLJI4aVlz8aWHwnj2H+bWUBtJ5fTf48Sgfp/i6HURNfmzTY6hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
	b=5fjp6RjVFlTcJw1i7/t5ZoF+MR7mS4o6Rfc4fStEjOs4hBBLv5LKxtAXwC+GsrMgJ5OD
	 tRBSoevomzw4BJabhUho8kl0yLBxvdA3SiianIHMT+zAgH/b2wXKowCPcnvj5FB1O/hDk
	 P9VrGr/qTWCmVVevw4/b6tnBDedqi9Y18RS9QpI6O4rKgvg50NXo1l8SSFNcni8H4pIVw
	 F1/BZoigtjJomifgPl05P/E2g0HKFAA73FSlLtsH6Dduf0jNuPZxc7VJFbUkqrVOf3qX2
	 K/A4d7DTDP8usAkrL9pqFhH0Lx5OGsXSreKko5dHo+oTDkPyRsXIpWSq+5nUuchUE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C66606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cd7qruH3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VuolMJWh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUBDe1282595
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=; b=Cd7qruH32Rgyh7Vk
	FYpJhWNtqQazHi3XsLvmacteu8kqnE4TK4ra+X/eeKTwF31yaK9J6rZgz+nTHcIy
	TdvL+SSp+gqvE8fY3eSVA2BnI2SAwBy8IfIceM8txXHH9lHFqP2eK7KfWOfOFoq4
	zsS45eBcJOpTNXi/O3rm4daXhVEnhUFA+ej/97L3JZPyW105Hl0dVp9hgCr+yOZ8
	iYbKBnP36DE0V+NBT2Lawkjt+rE4fpj5xzJu6HMP78fYuyeyD88LiyNVXTvJLf2L
	1Khb7hEmd63EbJFh55rhS1DkA3qswAkPsGgzRXddco59ISFuw6d/21yTWjtq5qTB
	yw8o3Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw168y82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:34:51 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc0ae52207so322137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796920490; x=1797525290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=VuolMJWhmFxPECGuHNx2Ylo+BTfdv36lhHIb2DQWWNP7VOFzTA6dEQ6S55Nha1eH3v
         1LitTi/INQIpiXaloN3iMlgbiJB1uIM9nMjQtNtlY6nBamS0fdWmEP628CDM5N5RqwUj
         ygUOQ3Pplg63QfQ+guD5Xen7F1UpIgsD7SFJgaTb1Xp+ZG21Whb464/v3Rdu8CEddf5t
         llySihJ9MnlxLRj3AI+TKffkX7QtaixwsA8j80tiRjKDaeTID+l5hjxK3/E2bxNJmgwi
         Pp+hAPrW1cxQtPGS7cSgaT03WoIA8CP7+3F0kicF0GKBt7gtknr2JYmQE4iVX5aV2sah
         qReg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920490; x=1797525290;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b31kPojZbptlsyuflnpHYSEKFUOL4dVhfwjKdY1/SfI=;
        b=TZ4PZAULFR1SuMaCfo/xiK57Cp9kfAO2/TjIflOsF1rM/xZCz1psXcUmEgeB0IJjFX
         c+60zckxWPREg5oBiO47DMJNsmbH0B37qJMKnQK7VQo89VTbgvzRPjW1uA2k2B+aPC9A
         xdVPEYEEnEjsrAJhrQoYQ1mAQhKSEJ0qdpjUUONOZOzlPBF1nGEnTweIdBZTDto+a+sg
         zpp8Ye5a3psJSRDOhNmTiuxiEY/w6E2SsKLDH0q0nqYmIv4IOtEYHoC0K5L5+Bnn6s52
         HnVFjjp089XMVEXTKNxOlvNk18B+wehtKq+NM+1t3xsNwRWEfYpN8pvqBXOSCXbmMyUp
         oyQA==
X-Forwarded-Encrypted: i=1; AL+hErFYIrXLeP/lyw/OFPnkcvuB3a1fTyJGYsBZK6KGfIWIrjYJ8urfkiDpDxpCVT0ow/u/g54I7WcY42hWqsHp@vger.kernel.org
X-Gm-Message-State: AB4q+uH7MsnRDKxRCtQOTYMMc9B2RQjeVk9fIwlZDE4ql74tAnucD/gY
	gExpuoFzmHRvN9NkmzR7pp3zJiQlKbqK5/cwaHqZ1TlFfzm6R0Vc2mUd2SNPGQNGAA0gzUGUNwI
	Gmu/2OBlI+8J3n5QS70FTVtdmlgXSC8AHG6qPHmoRhbwNVO8mflV3i4X3cpPxIux/DII9
X-Gm-Gg: AZFdTZe+4MbFkEx6HG0KqEYJ23M2M+HE/3wwMF2+m1DAUUWNhkJLnJ6AWnTYnwryMcc
	f/tF3yfFCoQ9wcoWtvaHxIgkt/8W7O6P/ocxC8joshh7uOVBrjT1QI4wxzyIUbJkIEgPYSsltHr
	YXqjPlB8EXLULuUuHgcKD/TZevGTazSIWI3+ZCfH0MpGAFqfMmV0h223vAim0MKR6+SmJ1qmb7T
	pEqGEozJwiEojqAEd+b12a6z4RwvLn5DSmImVtx8Lm1z5TDOjA66A6Bk4HfcIsWW0YcoZ9WJmQw
	NIpDu/3lk6X+LpUHSZcrbF5W2PRMJ+1MDBnpiLxPImiqO9s5P6Gs/l4djJtP8SGTwRGSQQQssgX
	7nO79+W4bgJ8Wfao4ywLtd7HTz6Rl7/wUa5ea+qztPaTKLy9ffcGmIn9RRSLaFNBxuFS6oqM=
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778815137.0.1796920490138;
        Thu, 10 Dec 2026 08:34:50 -0800 (PST)
X-Received: by 2002:a67:f5c5:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7db4fd14f8emr3778783137.0.1796920489664;
        Thu, 10 Dec 2026 08:34:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a453c0sm2214e87.61.2026.12.10.08.34.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:34:48 -0800 (PST)
Message-ID: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:34:44 +0100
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
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: fabricioakio@gmail.com, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Charles Keepax
 <ckeepax@opensource.cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Rob Herring
 <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com,
        Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
        linux-arm-msm@vger.kernel.org
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfXw+eY0KKYNMY0
 JIIdK35423IscDtfQ798yKE8s45UMJfmfvoXvqgpEfrNJq9+OdA5mMxbToejYrHaulI1nd7SVA/
 TxVxbjrjwXrEAuif7j72MVT+C8WO89E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NSBTYWx0ZWRfX9ex9tzu0ginQ
 igTTZseyycl5OH1a1TFcsKqkppT5vG2FPrKw9SguI/6FT79hOWYIDahgNJdXcbvl64aQq1l4Zo3
 XvsIsoh6F/AsQYn6kX12sblhymKqqcqXUxwg79ALLQcKo2xAhwjquObSD1UG6/7YNxAukopGlZH
 qoOM2AFEL5kVzvWnpTBPqGV2nkhO/3iMBt2+K88kAZmq0bHD4vm9tvppPSURGFJX8I1ZloBPg7z
 20W/ZPu+hA8+L52POObikoSAgjfYTfIC0vawhOcz9NpBv5dQUle1S3Bc7nCCngoyGSGrlvnbHDL
 kvzoNu8CEa/sAO3qspn0PpqWrj2IY/1mI3l/zGEAAKGgcC/sGvcfeDAdxNF5ks6WtXZZiHhAiM3
 /sLL+ymMTsyAfDng9FIM1YfeWlPU0rznglqd8Tu5MahSf7UsJZUIbpJRYmukNl7EKNvNF+b0GMz
 3O2HTDTgQS8xOjgGYIA==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ad4ab cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=FOIhp0Z3fCaOPVzacNEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: PwFITuwCbn1aJcINv8aoZuXL7jcG1IQm
X-Proofpoint-ORIG-GUID: PwFITuwCbn1aJcINv8aoZuXL7jcG1IQm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100065

On 12/10/26 5:32 PM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The CS47L35's two SLIMbus DAIs carry no channel numbers of their own.
> Give them the numbers the DSP's SLIMbus ports are then given, the vendor
> kernel's: receive 144 and 145 and transmit 128 to 131 for the first DAI,
> receive 146 and 147 and transmit 132 and 133 for the second.

Are there any defines for that?

Konrad
