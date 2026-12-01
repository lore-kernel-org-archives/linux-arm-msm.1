Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126217;
	b=ppd6PFavdM1y6WG5Gt7ECH4N+bYOKtyKIuxuWOW9pN8JjXWOQdeWtkxxM5skNhc0Aib3
	 Y/uo33zEwlvk4UxR/Wb9Rt9mRrsyj8O2eLvJoNV9LLN/hJ0YSvWDrazJ4uj95Cw/njqnu
	 WL+It8/9iTqYwZUHz7KGxN2qzXOCoCBbXIR45B9bT0DWDz01vMPfCyuVijonTvA0EJEdI
	 Qne4QRIEW5xMlApMkertkMRWXwugXxnBwMWb1YLvrxBVHud8anqC2YULh3O9TKVk5j543
	 RBfLFtyasWzUxqUfYaF9UYptrasJvCRH3SLgYJT/b0L1H+B6R90ZwVMF+w6Sr4reFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=;
	b=iq8S+yU/rXzp43TjUQlDQReveKR10D4rRNg6q/iYURzjupwWbabiDaVL61dMe+83K19m
	 KcXJo4a87MMigilJt0C8CPnp8fx+peF/qRzxmh39zMGpK/mBF5AybZ3JtnzvyP3rIg+M/
	 1lYkWyH07B03lCmXyWMH/vsHZmdwbhAvtW1/0xkkEuAIRuNs7wwZq98Obhn6V1we4mTVv
	 ESWNB9npJhnfGhljgwORwbLwjdeFx+8zXlQcpn7Jy+JwTpxrSbRvcTLKsMUqEtFb1gJ+t
	 OujrSMhxs7lSVEpUK4GDskvjms0qllj7UAjjVjilagTs1TdPOf/hB3EW5hbOFKNYeUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8+6J9R+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoslZXvD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C384606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 11:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C384606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U8+6J9R+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoslZXvD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1ARXEG3032904
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 11:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=; b=U8+6J9R+P5OoLZDq
	yRLtepaQYRYYt1JUt5butXVxS53EtrSegP2obo9xiKuYHeVVY9uT4m9obFabsqYQ
	Dd6cMI/ZohcXJGYzLFPeu2xXSlx1bnGeE4/3CTJBhRYTjoxWhe0cpt6VHzoVQhy9
	ODpeyL4p3JETPg/+JiSyrFBuMCUdKYULVsF1kldkLvl0qQ/LdtcQyB58agYbKWZ+
	W4YMb31tEbM9QIPudM6Pjb/TYYJc4SKbKXjR3AmKHF7i7TaUOGo77UH2Os0pPiDM
	s6/lQoQXUAOsmWyyQfApcVMuNxCxcmZSc307Zxy1rEz7gx3EJvX1RGEVbOkFzLUO
	TtIsCg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1gykp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:56:55 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso25706341cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796126214; x=1796731014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=;
        b=HoslZXvDcYEEdjFboxSTGz9m3fpUeHyZt3YxUsCm5mazpoy3do1yhnxoqelPO/Rnyh
         OT08fTFcMchlYgEsIwND9eiTc7dDjgy7cG19ciq0lgiKDagjG0CCSVkdW4xzlomAaP1s
         2ycvGovf/UB7bNIHJdpjuC2+ImSR+skhhU3cENgTHb3CNb6uOV91Su7A+rAzsE+y/ELD
         F5B1KjTouqUBC8/YZHbZMt8WzViFk2jr39ZY3NlkbZr8HZcZdi8Uax5F1VaiGVxRzZV6
         aO3QxTmuJgI6UKhGAojxmpzkgSCh5p2HsXfKC/mx3yDZ4GD9RNiGBhrJq1O+6PsCGiNM
         WVvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126214; x=1796731014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0rNR63vvToPZUSbpk9HLKrThNO7Gt9gpxCBFtoeFFY=;
        b=Q5QjBpCTkSbvnNstMOV/4ni/f4tfkxIV+RQEcVBHlSwAApYGmrHYWm1FjNdViAHHx8
         MjV/RphkFrbpVUybdvn+ww6OJ8h3maHJDZgCeeLXKH4K98bJgSUxpzvBkxTXMLDcDmmS
         suXmyOBkJgn3m4WxK6RnnqI3cRiz/BuF7+gO5SnyubDedOyGK09S8MxL8++e8a5gXbm8
         p2B3aJVnBbmzMcUIwQmhx05ZnwX2dvxqb+anCMt+ug8r+6XvGwizCPBcUYY0GfS3XbPk
         Es9bbJU1UTR2/honHca5QkLChGrUdV1Hb2ItVPV2NYjQaQgKK302vhALAGSsqMtZmgMX
         O3Ww==
X-Gm-Message-State: APuU4Z+qikbRGM/SKFkdrqNr3lxIWO7DV9u8nSHQuag+6+V9zIl4SgA2
	xT3vZeGMMuUsz/JykDTA+C3u2rwO8OElnXDKzoUWnwOnZ74d3BINpHXEeqZMqKZEhOCvBZGjDsW
	RTjTe0jQPPluEvE9zdJ2ohsY/V5h+LsIQ1/7wCyeCag0CVRMNMwNtB3qaWq5+Kw9+lK/D
X-Gm-Gg: AZFdTZeSUdpU81jaDgWgiqHJv8rAM+iNkCfRroADs0HvEuO1JSVLX1bnh1amyStJJ2q
	omzT4RsZ0EcWlOKj7bx/Y0QvhHpHP3eN6BdSnuawma0JwishpuXRZ7qi1UWX0L3eE6gaIz3Vb6k
	708W32pTXIIb7Mz6NXEWiFKpMM5/xNLzl7pVgxatPfBnikWxsSmb0MJhSnvgqz9agSNQWuXiyZf
	co5iPIX/XFawC0y3YUM++wJ24nvyZvWbw9J+fFK0fEfT9oEKjWpcjizQ3LEmXB44ibo5Cn743Rh
	ZXhGHYzENGuwtQjHk45eBupuJxcnGs7X5/IP4r3tt2EZSTJcRVsPTSLtGh/7nFyM2tcd0WgXqMh
	leeQcaHR+eMhn4t9IZNzP9iqhcG7LP/SrVSzZb43of9MZ1rG+pzik3U8mP4+ehXE+fPtJiw==
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr654423421cf.2.1796126214415;
        Tue, 01 Dec 2026 03:56:54 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr654423011cf.2.1796126213880;
        Tue, 01 Dec 2026 03:56:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1229261566b.43.2026.12.01.03.56.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:56:53 -0800 (PST)
Message-ID: <2358756b-4107-410c-9d07-896d6c576921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:56:51 +0100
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
Subject: Re: [PATCH] soc: qcom: aoss: Fix the prevent_aoss_sleep message
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-aoss-prevent-sleep-v1-1-aaf987147148@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ckW4bWaikBaxcLHCdgwxBPo2ugTa7Cd9
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eb607 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=tIYcIrDXasiv6poZackA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfXzVjfyWr0pb9k
 FNz+avoBfikAGJP3M41q2L9Yglbo6UktYX/3xi1h0Kx3FnF+txRFBFdc+lllzhXv+Ce03SNDjpD
 CEMWCW/F8vfv1kMK+OZ8ZWxUQxLS9FE=
X-Proofpoint-GUID: ckW4bWaikBaxcLHCdgwxBPo2ugTa7Cd9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NyBTYWx0ZWRfX0heH0W/d8sUA
 86p5d45+biudaSkHdlNor+tZ3qV7Heo12aFzb0zMY4PzuV6tjZGYIQBwTiugNocEKYa10i1Alyl
 Go6HH89tvrJUBU0OzoHVi/AojCJe/6S7xVoDLrmZ5DOmADc6obBGqt7ozqX+yxOYF+v4nHIBu+b
 MRONFbyqXHJefvS21MrjQp5yFlu+yhd8V4XbdVjjvwr2Szw6sYA1huf/RGFrqWZmJAg33YlCUAE
 xc3/Jk2WvPpNssmL25P9rVZFtYzM3lP94JMgh2B8P3/p3Sifwrq6fjWUonSQ0kxBtfx0DRuOV7g
 EUh9UB38DNC8Q4ziI65Vky9+wNy5AlHTdsXVGpExonGfDvPetII1DMpD6VDajbE/Jo3VzjDfuts
 qoz/EI1JiB5XaeLiSbKB3HiL/rhJottszXhSq+ercra7PiUL5T853ezqU67IQeszkZLw83DKjz+
 QrsMeHDuqMhPzyij2/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010047

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The AOP keeps the AOSS out of sleep on {class: aoss_slp, res: sleep,
> val: disable}. The prevent_aoss_sleep debugfs entry sends "res: sleep:
> %s" without the val key, and maps Y, which asks to prevent sleep, to
> "enable".
> 
> On a Samsung Galaxy Book4 Edge 14 (X1E-80-100), writing either Y or N
> to the entry left the AOSD residency at 97 to 98 % of a suspend, while
> the message above kept it at 0. Send that message, with "disable" for
> Y and "enable" for N.
> 
> Fixes: d51d984c5525 ("soc: qcom: aoss: Add debugfs interface for sending messages")
> Link: https://github.com/omacom/omarchy/discussions/15860#discussioncomment-19640176
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
