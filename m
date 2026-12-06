Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552726;
	b=rlTYBO+yofMX3gbZ1f5cappRHC5M3oFEJyoRTqp10hcbLCYUnK32Qcjn9KsWZgpWIt5c
	 mnhrc5Zz7ZRph/l/KvAIzfpFLHNiybfSXRyIG7J7IzszwfaXZamwprq2KKq8bIZ4Gr7SJ
	 As58Pp8mV7TMQEAv5EdWu4VaWEYsFkpgaMsT2xNgFLQRRcdIeYAbz4Q8MAPl0qx/u8Czi
	 fw+NrvvT3h3TCzXHojwBfH8HkrZscpC0K/WF4wc/+3DwKfMsy9GHExjjEb8vj3vu09DPc
	 CAu84kDRpmknTPzfsUtn2oIumuRDj6ORLhuDSPz3uuawnVslwEEhIBQv9zdl29KghOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
	b=zk9+1Np/H9HHsKDDkJXAG0uyH5pGTVl0hymL0N3r6s8RWhGtARdryQV5SXI4jYdoz778
	 d7if+6Nekh9DLMyrFdlddmEP5R3qDTY90waDhlqsm7H9De6NM4JiS9mZeS99SMrGpoHuR
	 eFqinK5p0xc4uKwXnvgzI3lqAKQ6XeocQao4unKVEKDM7yT6TziI07jq7JztWcgj2subi
	 v9hoL1DaK944aa1GvNhy4moPuqr9I3pXAU2ZRlTPBTPyr3PnVMEsXHHYQinVu4GXqMBS4
	 4SlSSN5ltTYbjJndCvFtAACyPTpsrSBbdMLQ8H0/NZBGDAN1GnqwhbyR4FLz1JepLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooRYNT3v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXXDLOKD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4342C606A332
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4342C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooRYNT3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXXDLOKD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALBi03990311
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=O7Tf34fw7TsOgdGgNfoHIlcp
	k6+RFWUpQwvCzpasv8I=; b=ooRYNT3vmOmtx5mskXGPTecD4cb0iHUTX5kRm6rZ
	PkcvYMvba6hvhiLVanAD9D3QWaD5Is48ivJ+dXGTbGeFaYs7koDc4xBb5qu70dKc
	qpFzjELgK5Bfoo/6FjyFF4qEvbpbX9x/eB7XISWSrXqV0k1/xBYz5qeR48w3Q90m
	MRuYoTyWdXXLNC0WVholmPDZmz2St8dO7N2CXevBbqKHLkK+gzg+qKTFhDE+3ovH
	Izbm3sBhDlfhetf/t2v8etSinNi6oGqueyN6xIXdNiTiA59tjwHeA0ioRI8o6oAK
	8v+DDowzSdTugSMOLsrhZFLhhWaBKVtwzXqS6LQiTSEvoQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj390d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:25:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495af07676so352652485a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796552723; x=1797157523; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
        b=PXXDLOKD76lyCKYVi4th8WgfUfMXSPjtKUIMMKeFoDoqZyRxSDyln+keYnGt28TP9Y
         8unfxtNKtw6QYihgHDNrFpiKBejP14q4OJMNut1IS9R7ddE9vj710ZH/LMJ8h+k06dxb
         VgBtyyduGP7KMKMvKmqK4Q14cILjd+UmYVQOEoF/EkdGaBQCIhx/mL7V5ALjL+Q378oD
         Xv3gnv6DIaIj6uf1+TVQ0ifgGKx9dUOp2ucJfdbSGejIcwo8v2LJrwcrYodzuT8Joc1k
         koz4CYY8+2iw5QZL3c5b/Dmxf0LcPvLJEz5Yj5n/dGzSt4x0II4rgGd0ptKME/NuFyPO
         ukKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552723; x=1797157523;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
        b=GrvGYUtN6Q9oM3xNM966QpIqfkaZm4Ks4BiDDfM9R1kU9V8DycWJGkfZxzCrJ1G354
         UfNK1nwm0S2apqMqV5Sy8dUQmmSZxf1+yAYlRBtNq4jTMbl3gPnm+vWiU5kILpZnZovX
         wsE/olUupXPbdVBfXQ0WD1NDBsdUn24/RtIAqmt38wDRDDg2nAYl2jjPHW1dJ/b3juKg
         jLufXqblnEovGL71Ztb8TjYAOKieoQ5s/AOnc87vVPhdl/oQcVptntzHJvBqnIW5Wq/u
         v4/hEUdBuRAXxCGho2NGdIwmaN8O7QtqpXAoF8N0J60dY+iYsKQIreAo6VdnQygVDkNe
         T2PQ==
X-Forwarded-Encrypted: i=1; AL+hErHan1JFezq49PhiMRavMDfN7bwaoL3mEKpVNVMmbzWLc7unJ5S6H80SlD7Ru8HWO+HruxQy2a6kqGXayeEu@vger.kernel.org
X-Gm-Message-State: APuU4Z8TscxuPqX7BiupydujWE23FfpavqTbWgdXQnqrxHoBFvl9zgjp
	SqqQueo/3fmBSbZagPCqBgMxQkBEGwlbUNN4LqXsDrsKODRzXN/qOYhPcgNY1HNgKTd7CI/tjPe
	Lt7Caz/HlSBeANCTPSJ61jWQ1o5HxNA9CrjhrNEPI3/AveQtE5x24Ijlg2rP/94lI3KyN
X-Gm-Gg: AZFdTZcEs/cn7+So3FaALT+tNWqRMiIvESghUjSp6sDRwzDXF9JpSKTMqj9BMc2i3bd
	hjmieWOW5YEDmhZrpQ8yjwU02WNeH19j3OpWq+y7/T1MdNg0rdRKHcGt9wXeC9z5p49vK67yOAd
	zu/lHKGdXs6QUtg43UVWWt7DlPul0256iz9Vg5zZA4GmW49wl0Q5RCw05HMV1X7qBM3tjpdeoy6
	dYaDLioAUn9+XrlpkgzMXK+0xY7WdJR5bseVx8To54VQv4q+4jaUPp1S2zoKu7PmgY0mRHwyoQZ
	8YwjL/EUgp3QAmaD7EwG2os8B65yUdHB9GEWHQBLF5zLUYpYqk37iL3Lu1hSeo5Y0lVs3vxGFdH
	E/UgxO+dxp24PrqnaYWJkrBNK8Bod/ELQ5Q73DstFcNoMcgFLX4T329gkxvH6OeHU7h3KiuET5J
	Yq48kF56piEAPYXsKTyFQ602HEiUsly5CIfuJTISEv0N7dH3Of5iZVs0eCS18W
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1142040885a.59.1796552723405;
        Sun, 06 Dec 2026 02:25:23 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id af79cd13be357-94a82ddad0emr1142038785a.59.1796552722955;
        Sun, 06 Dec 2026 02:25:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3913ab16asm1099610e87.28.2026.12.06.02.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:25:21 -0800 (PST)
Date: Sun, 6 Dec 2026 12:25:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] drm/msm/dsi: implement transfer_batch using
 multi-packet CMD DMA
Message-ID: <3ygu7u2zgjay2srj7o672umfa5fvrdjg4uipnfzl7clfntw3qh@ssa644f3pmhv>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-3-vlwwwwww@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129130026.581466-3-vlwwwwww@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX9P1MnKf6qVH4
 XVkLdHklD9eqUimRr/TMTRsiEQuA486cZRbV8dZsZuY7LF6Bgkipm8N5uaPxbt4z/sQyoUR0fw9
 QRLweBAS3zVNpSeRBYYPV6siIHryNHk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX+ZKjiPs5Ta6P
 fAyVNCWFsNyOlJ1V/QZVuF63nMNDUH3+e94rxe9LEsymJ9r0Z3tKbZdlDnFkgVBAIrIITBnQvHA
 7Kxn6/TUPHfgQ/L7fssbmuIlyW63k1awSCFjG5pwvxBJQdMhSQTWuqj3GqhocFvKepvYicSwR7d
 iBW1mHqxPf3S79W1Ldhg7MV6QInjQG8mW9b7D6tOsklhYo4IkW4RIo6Samrqpgma08M9CPTJawu
 rOUU0iQ0gE2KXusCCmjGM1T69u6z9ZiBzViJ3sP5a0hcsJyOKAJNF3b/YDblIxBRtsc3+QpCyQ0
 eXpstRCjtLSGI2IC2tKfRhIHTRYAhJItVVGkr+eFto/F/jDi23Xt4W9YCbQXtPWqN7EqZ8OzhZ/
 D62/FIGPuUOjSynM3boUr3agdzxN7iN5izcnjvA40toBRWY0Kj+fDupBQbA4CrISIDBy5x/8ryc
 oKjj6YYxTkFqXDQYKCA==
X-Proofpoint-ORIG-GUID: QrNfBG07_jO6TOaRDTkO9YkjHYOws5U-
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b153815 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=hD7W4M4gMzzrtrCYOTgA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: QrNfBG07_jO6TOaRDTkO9YkjHYOws5U-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034

On Sun, Nov 29, 2026 at 04:00:23PM +0300, Vladimir Bely wrote:
> The MSM DSI command DMA engine natively supports chaining multiple
> packets in a single DMA buffer by setting BIT(7) ("Last packet") only on
> the final packet of the transfer.  Previously, each mipi_dsi_msg was
> dispatched as its own DMA transfer, meaning every command in video mode
> paid a full dsi_wait4video_eng_busy() cycle (~33 ms at 60 Hz) on DSI 6G
> controllers without hardware DMA scheduling.
> 
> For panels whose brightness updates require multiple DCS commands (such
> as Samsung S6E88A0 AMOLED panels sending test-key, AOR, ELVSS, gamma,
> latch, and test-key-off = 6 commands, 80 bytes total), a single
> brightness change took ~200-230 ms (~4.5 updates/sec).
> 
> Implement struct mipi_dsi_host_ops.transfer_batch() by packing
> contiguous write-only messages that share the same LPM flag into a
> single CMD DMA buffer (splitting cleanly if a chunk exceeds the BLLP or
> TX buffer limit, and falling back to single-message transfer for reads
> or empty messages).  Tested on Samsung Galaxy A3 (SM-A300F, MSM8916,
> DSI 6G v1.3): backlight updates drop from ~200 ms to ~35 ms (~6x faster)
> with all 6 commands sent atomically in a single VBLANK.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/gpu/drm/msm/dsi/dsi.h         |   4 +
>  drivers/gpu/drm/msm/dsi/dsi_host.c    | 187 +++++++++++++++++++++++---
>  drivers/gpu/drm/msm/dsi/dsi_manager.c |  40 ++++++
>  3 files changed, 214 insertions(+), 17 deletions(-)
> 

Acked-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
