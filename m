Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119327;
	b=KloOzSov8cr2k9aknc3Ew9Oqztz5qxBHb0LFEMieyZcgyY87+C6iKl3vyrnEA5wKq0ux
	 8ky7wVDQsbLSTHFaxBbqFH5WP33cpc9kLr5/+xMmdJERLL9u6NGFA5imOHVMffd3JsXwa
	 l2qskkKZdlsazZp6YeJG5yNlI2njggdCo6HGX8Sqyv7mXygzs8SnYNWkxswaSsNv5mwuQ
	 U/kDVd/W0cbVXlTobY2Ia2n2iS9cCx1wkRgCq9qzIwIGZ7jEt6eYccd89FDlTaIgjTxB/
	 eyPUWgVaJRTt3FdVoL5KOzEMHA2JPff9uVNATD6NUcgafcz9m3efO6zvHyWKPdE4uVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
	b=pIc0uq39zpCOKztqXHMqlAWirOoui5ekA+rX+sIqoc0PRsnjPha5DZ9gPzKT3LF3UxCe
	 RY3g/rYWhqsvdM+Kih0CkYJN2uwYIVrZ/SFV4kRI8J7YMl5+IoTPmFefbk5BwRUzuPlsa
	 s44pguvTiK1bTHskcoVFi2T/rUp8pS9pcjK1zpzeHQiFbSBLz/K9BF5SbqNsvbCHVN6Ag
	 lo2Lguolxd3bjibSp4xXXTrJ/7PmiM70f6R9SlDPtSSp8jJHH8MTUqMeyaHvYi/eS3qc9
	 OVPfcGbQpQ10P4HygYQoFQPOViA1sdZKbtJIYz8wwHxgVSIkvxHwlvn4bvYG3Gv66oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPGev1wC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87881606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87881606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSiiIBQb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPGev1wC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nVJr1232530
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:02:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=; b=bSiiIBQbEOxmDQ0b
	mmuJ3UmnFSIt8bcNJJijFi2+s3p1WRnZyp44gVnSXFsfei5RWO1fG/GepctOh4RI
	fuhs72k2jtsXAXnKIaGd9Bbp3x8wO/4lbCtHLzVSnWJxNh5xZFnUNcnryJ+EV7iR
	UylQWArVcaRMUG9i4tPyn39pRXINJPzFTpeyE7wNumaFqOfwsPj2+GkC44caQCYP
	Dz5ycqSpwXWPFBr+tFf6dQdcOFF1RCts4ru1jiXpIW+AAC8YStDyrxqfn2JGLEcQ
	XOHNmNPdf2wFCJ/kCCMnZEGOYBl0ckGZK7SeIVn5DKmslBLAZ1hj788NYuvARToZ
	D3erBg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgtf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:02:06 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso106690715ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119324; x=1796724124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
        b=KPGev1wCpIrhHyouwvBfpCuvwshJPm9J7HUKn0pcQc3bMP/V9piNc7jPROdfUi/J9o
         5nXC3ZpoLubTmoHRtj90sRMyx7y72nwFDOx+z7jwwbnBZOryGvyRZ7IAt022W5dJWG9Q
         5B/2vkVTfnqBOzQZCb+piYbD03h8hO7pP2AoKisroU+dYHOzL4iVN2t5eKZgW0VjHJvv
         JUNHbcOSQyyGETmAvXKGVSmu7mMNs35K0qxBdVEUnHUgNapeMhPxBLn3z3yfFf33m10+
         63Sy6vV8/sli+D69v49Y60IoiJ3iriA8ibmzJXS0nA3AlTKJ4h7smTVpYqKHfAsLYgrp
         aQow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119324; x=1796724124;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtl0dexmjfIZw7nj7uA5tvGjjUSxQ20Bzi4NREtSAmk=;
        b=JgLAJxW6QSbuzkCvBOoAOSMBr1mTwgd2mMW4BSbBP8oG6ViyjHbDT8BdIABEWBILPZ
         XZ7Pr1wjqnyZM2rN4SGXBIIvYTzGkQodSAF7LhBbcmQX1ngRBMdf7QCRUuhUAh8D2og2
         faKAYYfjVaU07NvjO4vNRCFCvoeoYbudDpeDSf7HbWNJRD/RodmQh0EPXFZCmGSvoWzy
         hRO5xM5jVU3kPrrEjqN6O9sxCSdG1RvsWA6DZaLnJIvQyiNjiO8ZzvJa+FEKxoUgg+K0
         C3nWHvVmp3CPnLIGqwjVBGX21Rr5/1Yj4X1TcZQnFrr5mmlWYT7oaof2R6SqksjwnX3n
         Ez6w==
X-Forwarded-Encrypted: i=1; AL+hErGmhCB7negSj3u193IQlns+XNyf1RembeWTnsFbqdRQkDy3U8c+ESyu0YSTStD5zLrZ739UIMgsSEYE7yOp@vger.kernel.org
X-Gm-Message-State: APuU4Z9rTVVQ/lMTtXL4Brep36s9alAheZZ+d++1HyUYh16b3YLNEQFQ
	w93LzuigeycbUnpA+XNO3By9F/A4VNIHeJLfS7GEXd7ouFoOj9L09/7Z2p7lclLWeo4b9CVEtJO
	Wm4V8T9OVwAQjNslkbLSPqV+2sqUG8hpIXzT/aVosETT207X+U4OXz6AAzoTdapC3g/EA
X-Gm-Gg: AZFdTZfQDHaxtDy4U9WnYSi4QSidtSNvHDKOEc9pfklfBGPhkDp01RrFFulNPXgIxYN
	PPLa/BZRtui5EAOOOWdZEVEknBUzyawQ+OR3BZPOBsxE4+lUIdGgW7lDKZN1WESdYU3HAqxjJgx
	CTaT7L4s2GRcGCo5/zXIg+3ScwdIqjuzlF2HogrNoFC2WIpVuP6124YAKnbwDMYpntfz1vYDqI0
	D2Ao6ObPtCnfupk6NxW7amurAJorFNgNXT45HqhukqDTqU3YBOonWz9iWmu58LxzmGa4yajBlnY
	SnBA4PUjS6d4rbFwvtz/H84B/7Qn/FDli+j6xcrM78ac3FbgZ4oNpDIKsGhwAW5yBE/hoZSqJZB
	A3PJ1uoM/7fUeh+MRDCAfgvXmf+HgO0xfqJS0c4pvddb57/z9dhG2mh5cg055nzflnwF8mhqGgR
	gq
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f03f181800mr331424615ad.55.1796119324569;
        Tue, 01 Dec 2026 02:02:04 -0800 (PST)
X-Received: by 2002:a17:903:1a06:b0:2e9:8202:5083 with SMTP id d9443c01a7336-2f03f181800mr331424325ad.55.1796119324099;
        Tue, 01 Dec 2026 02:02:04 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f051a566f7sm169953575ad.41.2026.12.01.02.02.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:02:03 -0800 (PST)
Message-ID: <0fc5f49a-963e-4083-bd55-1544feb4334f@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:31:58 +0530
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
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2
 labels
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bLALZUx9-na88NlR4AI0K_-3vO9o64W0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfXwb0ZrIKPSiqL
 OcW8I7J9W0ML3zPsbZAlMKTTN/q9euGuqJvbDEt2+f0By8Ad7/TM/gzqudowajJMygJSAy/NSG2
 rcLY6A365uwcMe8/Jun+pJ++xJtbM85V0Y0kNFjvwFGeYwO8w+Jsbop0H9qealzliTXD7dK29IN
 5y9Zj3p7xBhlBE+FTRuyIqOYG/IDi3jNTfyHaSGmZo0b2kYDLlSkQPJA/r69KFgRkvxbgSiHJvF
 wDeeHlHDwzeGxRQ/NMQKTisJPh8lLEZhVrB1Y38FP5W39TxFmxeb9/aUsYJ/cAYBFtZToqAYi2q
 hbrcbMCBSUF8rWPFjDewMdw6K0pYqrMk6PhAdwS1peJWFr2Oy1Xd2j6K3HSIMqdfKtxeg5EC+8I
 hSPdo8CqDbVlY5qLL858JBNUDD9kJwKlEaL2z+waIe37peBQSSFjfr6cNtWjbI9ECr1c0hobt5E
 z+W5U38ouqGFMXS3FWQ==
X-Proofpoint-ORIG-GUID: bLALZUx9-na88NlR4AI0K_-3vO9o64W0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOSBTYWx0ZWRfX8BWbAQ9rO/N1
 RyHB3nMYrnai2PRo72rKIm84pWpB+pmmGHGjfvvvM96zPaa1rdr1k77cNg6OnGwBrvT0AAMDV6x
 RprMwMbE9FitCzyTWf/VMcup2bqhUcE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9b1e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=jadRUFQIl0nd7cZS4csA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010039

On 01-12-2026 14:32, Shawn Guo wrote:
> Nord has three ADSP instances. Add labels for adsp1 and adsp2.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
