Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499720;
	b=yOfnWKCcCdlAQM93wr+B4atUmps5Vr6p3CnjwC3xvVyp27C69MyvhLVMQuL290dMIK7d
	 Myqt4iD8JSaW+pynedC+4bdMi4Q8kUtq3Jz9LyrOHqsDAAZCPnYqCRiDwfecxKnFIjKPP
	 iKGExe0fQlJ2Iz38IY7bShJcdEHuvz217H4q2wBRbDC3RTl6EC0fwCQmwmgeCMc1D+Bas
	 RjriO1dIsK53SsyoxQYwmxlGhc/vvCJAK8XNtiIoL7hr9pLWjXbicuqCkfqeIfUirbRbb
	 snFZJvtvf2kS29VpNWgJ9BR6UF18vClZyiyxVV6gtbBOZdYWfVMdFY7IK4j5tpYHFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
	b=X9+Ik71ql806jCrm6IBezfUoCwfpCIrOLRv2QRrJKnFzrO6DSMTThXtUMvpTlvZtBY/Y
	 vCnis0Hh+AAoa34PhX1ZuOWJM/rgXllXnFO0R/uEeG1X9OMVFXWMPJJHJ2a0zImmzKOAt
	 Gt8laQRQ+FbBZA6PYq/n1AWo4mw1xNbm4mwBMsDY609QzYryq31+jw2aO6AiSxVLQEAIl
	 1u7uBD1pGmbHGTD9w3oOFYTyJULbnYTjoqj0I6NbOBSjnJkPjHDiaOnfrHms8+QQno1KC
	 yQFCgmJNuRT/QWCEZKJNugjUd0ryDtJjHHfKfj9KH5IzMby6rg3ozPX03Sj6JtODQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NrBuIb22;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cO5XP/B/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BDA606A681
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BDA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NrBuIb22;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cO5XP/B/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cVdq3571643
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=; b=NrBuIb22Zv14dk41
	WxGw336Wmt+l/cENy3m6nU4iWNdmXr91zlC1KptCXhy9bHOH9cI3r4trhAqaPBg9
	jazIWKpeGfGkQ9VAedkJzy4vOXYA/AW1kDH53g5LTcFitEo/b7izjmQqviV+kyaX
	Qwxdd6gv4dI/2dJQvU+MoXBoZOzC+HAZ33poAwvsH2eFrINF3UG4Ie+E/aQx9oid
	rR3Gzcd8iY3RVwEP/utYHXlMxpYWSccX9zyvS5urMTjlQA3ewy/ujiquWlcj1GXT
	uzD+4q5O1rQDBL5zcktP79DFWaF2kPKLkbnSXcq0zdkl0PABzxvukC+gGSrLuBJL
	jvZz0A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb65s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so7746545ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499718; x=1798104518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
        b=cO5XP/B/pKKQFqCPlXsRJBwofImlfeNsvTHoj17rCav9SFWrdDUABHJXJZfk1Oq0J2
         /+fylY31FsSwyOzaDyGmMhZMRuNBMd3INR8iTwc3LsHhGXA8eks3bRIb+Zcgx0wMtiT/
         ZntKCieSoJVxqN2Dy94uK5l1p9AX1VK9ZWZKfSCJxOmi7HRkqh6c445h5v1zyqanymgZ
         dUPoEb2ta7VBzabwlDV1bOiFdkpAFuDssp2UI/eT6pdJwWLs8ZgNCeTF7OfQMiYvipl4
         IbmZ7pebu9hqimhXKlCbAMmn7dny5Ul7LuLEJUHfgClcZW4jre4X8Y+igrd7ZVoiPM19
         xG5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499718; x=1798104518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
        b=YyXHUE+HC2VilMHi9VVOPnNdWwefhOKybPA5615FVw4edON3CC0FTLgc+hJnhVu1W9
         N/pfNZFMhwULUoR+vjDw1Mh9z+s21pRigE7JetiKJzKcp00McSIMdS8Egzg5fbUEgLh5
         58xUaQ8i6yOjfY47rAuDx71VmwmZlqt45i1VUSkWJUOPvBbl7htKqrjM4OxA+dx4QXjJ
         upAyEoZvsabIj/Whpwp1SsEccOZD5XQjU73jq9EIXMrRLgEU7J1X8nOIbg7qyNCv9m80
         y8aRpOnqP4dkr+EHPY8PuJ+BDKOLIFOxvSz08y1hSpKrnka4PKBw1lz8Ma/Ot6QgOzSl
         HnbQ==
X-Gm-Message-State: AB4q+uF4c7nUaMgv8kGghDXqXJMt7DS8E6hR5MkMFe1sgt/EC+sZVSZX
	VqRqo5ZWC/9DNqH8cstV6YVpZuCVx2o3by/M9rwVve5p1giwgKi9hbOnmoHDJ9BZSQbDGwEgQQP
	Y9bKu6VCStA1l7pUL+5psn3nJ7gF+z5IMje3/BnQLE9n+lY4qGw3aBRikV9QfQ9Hq6hDo
X-Gm-Gg: AZFdTZc7GP1XhbM24pBqXK45sRD2C/Zaj90WuKvEawJbUGxEFEAYj34UI1PXTGJEjRv
	AwkgxDpREcRXienPUnkcHtUCcTrpmUH+H73UQ1zybXpm2i5Ol53Zu+WN97cfErDPC5XH0yTR4Il
	vaES816E8BLBYa51IfXW+P1YIGMNmguNaCKgjTu7y5a5GbXFRU2vVNIk8i4Ygd7SKgeaHTTQwwj
	TQ2JZSpO+7fg3BV3icNtqmcXvORpnFzWk3ToUSp8LuPKtgxlHjWoBHtN/2KnpZ+Z7wu9M18aGtE
	r7cMrEN9fzMp543Cn2BLZDvgmLCnEmMDITzep7fBwoMBFtxSftmRRQSMTPMEco5YLJRWIjsd7Hm
	KrJVIwTkKdi5qdij+NgVHsbgb4WfYuooeswqt7+GL7X/z0Utf5qQzeAoBKhbHbXlIQLCWd4fu+e
	sAZib5JOEzcgo=
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id d9443c01a7336-2f548691da0mr9225795ad.0.1797499717777;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id d9443c01a7336-2f548691da0mr9225595ad.0.1797499717286;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm71619465ad.57.2026.12.17.01.28.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <d4305c06-cfbe-4d07-8bd4-729068e28272@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:58:33 +0530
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
Subject: Re: [PATCH] misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops
To: Ian Rogers <irogers@google.com>, Srinivas Kandagatla <srini@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261206172023.3905134-1-irogers@google.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261206172023.3905134-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xP13HdmTUzo-6hodkWzH0Gl4gJh3yYbx
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=1XWaLZrsAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=akwxxA4v-xpWGCnE0pEA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX+EbcCuwRussa
 WGGfkBX7lP8dXcf+0CquuEnZBiTsAqhSWo1v8e90VMlF9rFQVK4zFVWiDR8wRXzDBrtJBmpdT7z
 nyHko1DSdSDfiS8f/jYbIEgUguODqN0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfXzB/tt3I1YBWx
 N74cFP6czs7PuSHG5PzogKMSpEDF4tm39x6AAj2fAA1Q77SPd5yoRyEx3Om8p0/sKHZX0+pypGi
 R9Q/gJSwS64EPVQhTF4+tNKM4JjZlS9bnMn5GOdFTbga+updHNnhnNMG277/JwhVk/3x5+LB7XO
 Z8tTMOVSAL7mWrPbsCV0rFatVWLHWqJoIgUASvDRAAGzvUvW4eN/ImEBqkWnGGjgrmZYVc0UCU/
 THSyOvN7s+cDb12OAs2gufOcKMVvixlNox/IO7r3t921U+ojRenn4vNj2brN+Rrl2NVjZqEQ266
 IkySJmLkj1vwAJ0wpmDWy8/f6rDs5teHmDDHUpXyqrQLVKJoWYYlClIkFyaAnywWvx5ppTo+Wbw
 J4HpsWrId9AigfZWHgwDL4GIVNL8MwGkPy1XvaaGZPI7cNnV250IZ1t2DhylYtjSTdzByS0u3bJ
 SVPof6+ktT4t4C0DGyA==
X-Proofpoint-ORIG-GUID: xP13HdmTUzo-6hodkWzH0Gl4gJh3yYbx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 06-12-2026 22:50, Ian Rogers wrote:
> fastrpc_device_register() registers /dev/fastrpc-* character devices via
> misc_register() using fastrpc_fops. When userspace opens a miscdevice,
> misc_open() calls fops_get(iter->fops), which runs
> try_module_get(fops->owner) to prevent the owning module from being
> unloaded while file descriptors remain open.
> 
> Because fastrpc_fops omits .owner, try_module_get(NULL) silently
> succeeds without taking a module reference. Although
> fastrpc_device_open() takes a reference on fastrpc_channel_ctx, nothing
> pins fastrpc.ko itself, so rmmod fastrpc can unbind the rpmsg driver and
> unload the module while userspace still holds open file descriptors. Any
> subsequent ioctl() or release() on those descriptors then jumps into
> unmapped module text.
> 
> Set .owner = THIS_MODULE in fastrpc_fops so the core miscdevice open
> path pins the module while any /dev/fastrpc-* fd is open.
> 
> Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
> Signed-off-by: Ian Rogers <irogers@google.com>

nit: Cc: stable@vger.kernel.org
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
