Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111690;
	b=PtcYs4Dt4YB3d5Z8zn5CEMhJS0I2r/qlqIOmecrVUGcDrCCerti4IBovMPmpyqk3kV6Q
	 KNrgLK4mntb17AI/MYlQ4QYoklGwEjhbeVPXS45AP0wn8cPG53uT2YxzF2MTMRLqXYFzD
	 ypcNLcZMl2COzQP7ywuxPS57YFl9r54EnOMgtkv9E1rNlUty0La5Zg3WjOEQhpNjjL4rI
	 TlEJwMyZ3GksYZYhGuLYIj+KsZ7giltIx+FSuLDj4LHEyEknddGls5nHTAx3p0NZWXmNn
	 vXYeEIdTp/PZeFHCYl2t/lGrH+KC8zU7A4zUgR9hEqMmzMdr81hS58GM8RlFsTOetlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
	b=iEZY3/GsBl7RYTBnMlYSe8NVoiAPISDmLFub9jImeiTXdtpLzjxcT538cz9r/Hgqc7lJ
	 5g5sh977Y9zX8K8SRYHNc8NH5gg//vFF15zwvEAaheDRtu9xUSGIiM5QRj49dhPkRQCB1
	 Re6hAyDrX98a7l4yRB+GvMqMeW9Llrda3jjlqwKVr+Meel7cMZPk1F7OUZcsJwBaIq+b8
	 0NTKfN8vizCVfzjDUz4QDv5HBJOMOkD0omfuaNyfVdonkICt1DdWJrS6tZoL136Oo6ihA
	 TZcddDjY5mCuxosjZxHmoEMv1Lg450/QZjM8GK4wbZ4fxckAyoe90lDR4VA9VwNmSmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg8rLb6q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8B3606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg8rLb6q
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIab1u2773774
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=; b=Y1t7RQqG/dspTIbM
	ctNFNOR3KiAr8RS/mmqXMQNOILYdPrdt27Qg11Im+96ES0MnA5ttALhhtaK2m4hK
	28DjH6JH/vVpUDXXOeam2y8RALRoEmgqBouwM8vY+58bfaPWzrjaCDRTLrz+O6XM
	JxyExcqoNL4xGn9Xx7QZZnXk3xX2XbRrtqNs5dGSKnFrXYOw/Oyf/CHXTqi5UlPM
	JH6v2Q90YikzLPg3DH/3eJMZjcxgqQt1UmvK8IqHFlOizKU4Z6wAZMvwuMgeWlwn
	iYisat3B9/NVFYI27+nnM7fXAaA7r9cI++WRZHtzq6mPVjAJKoeaFst9a0QedFvJ
	w1abog==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsgcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3227439eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 13:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797111688; x=1797716488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
        b=Lg8rLb6q2TnX+ETqXgFo6u8WtKGkD9A5lUHN9DPs6Rkc1UUae4Vmo1qLqevE677Wb8
         jJ3XwHF5M+xm/NBgXDTcQSDEwLPOCxk2NGD0yZKx/zHDTWf3MkYbiCgeyRPQ2KM1gsmQ
         qYsejGA08S8xukgO179z3gKx9OjtQ8cEBaB1dry2WV3Q1UgEMV+ArLrCPL84kH6LBCBs
         /LMVfdQX/aVssNgS03UTqcL0LhUzHAZsl/3d31WtmoCAYFTEm5YYZlZlRhwHzjXIB8NA
         zNqYlByQwaAjxlberXHfvuJKJtrKpAbY0RDrXGOTtNaUCNY9oqrvD6UbBZ4SX/zYk0EK
         G9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111688; x=1797716488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
        b=M2jR3dQ29p/daz2SzLSSc6xFV0CAQEOiwAJNT3BYxCVCtnFJccA5SyjGcLgAgMcrGC
         SW+N5tbe1XGdCdhYPGh/Wz8PYsIV5Hier1YXIXWJESPweDC0P7ftH/j2grR4RR5kuKmt
         bCCuxtmCrOAaYssF+ScQpEOnN1b+STGIaL/8D7hxhGnxnaJzGkANVXXFn9eIiv+kZwMm
         3eH4BnN52LHGMUl2NSEEBjR1j8cUwmfN9nRVjCGUSrrqRg/zN3fIcrLnJe7HECp9w6lB
         W/Rh8qBg7MM+M1LjHt2+KAVIgqD1wMOy3m7jfImj6QToIISMGHYXKr/o3v2I0KX0+JUz
         YONQ==
X-Forwarded-Encrypted: i=1; AL+hErEaUWAFc0DpDJxGwZd2TnS/MXRBJjM6HxXuKsiijyX7juS5jVi6h35+ejkkKnn9tiOhkbB3zQATNX3SBCe+@vger.kernel.org
X-Gm-Message-State: AB4q+uF4bF5S0iWA2AZxkowRkKtTE04Z4DJSl9FGVGczbqLwRdFSryQS
	+V8iOlK9KobRe9CFXMODaLwC26DQLaag7EOdqVIiSxquA7YFx7WDqB5vDIbX6LFca3ThOOt2pt4
	J22PvZY3ocrNKv+PLvX+tQINdIt20iq+sngwVOifDah8opf684xGHSoTlqQjg0hzMkdrO
X-Gm-Gg: AZFdTZf3tCvEOdRi2MxFk2Tr7D7vPf66LkW57NxUvdqxfHdfu/pYqx1bC1APy9w/JwU
	6Pm/xwScKZttTsg+W7z03x3q4YiXAkTWTjio20S89BWaIMTVvTPJQr72tIx7Ucl/rSqKlzKzGuA
	Io8FP2xXg1BxrqBqCvprJ+MXX7T2FqC8+xSOQ75zdXMtAaQRHlw88FbUPfBoG/A/JB2FwLYkkZV
	E2d+mrVEAmhB4gjitqaqqguo1WZejd3nNZVNYtAOKHPE9Zh64yyZolAzpOOK3U1+Xy8e7x0h266
	a5I9Bjt4tmfl9Vg4xludwL7biHidUtrReghbp3GR9zju6dG17UyPeoT+BCFowtzkd23LsqRIxwZ
	cXePDGKmsyTA3xCPqV4BukUejX9LdSjgOEIinMMzPcxRsmvNzgVoOOglLgwrzybLM14/g4c7o5Q
	H6xFiBvChAaqGbSRWNWYhecvg=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr2915693eec.30.1797111688370;
        Sat, 12 Dec 2026 13:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr2915682eec.30.1797111687875;
        Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm10787237eec.22.2026.12.12.13.41.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Message-ID: <cefb3816-c935-44d6-81c1-4c0c73bc1a27@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:41:26 -0700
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
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6HMCVDv2a_LHmNXUblmUeI4kT_MQ1GLm
X-Proofpoint-ORIG-GUID: 6HMCVDv2a_LHmNXUblmUeI4kT_MQ1GLm
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dbf89 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=8oOGF9vb3mp8QmWEN_QA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX2z+MBMbACBR0
 vmkJhqVdLrtme/DVXR2rfR0GSCIjJdafMFdTetwJl+gAY4jkqOViwQfPusDFaBWnYqEtNKA1+sj
 20wajdSFVyxJa222+/QyKG4I1Y/HsiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX2BNLugvONErf
 QEXjUL9otHNLEFiC/xWDjLsvEii++Y/5lEICt5MwyVaNY4+3m2vQ6TwTjOgvYT+1Thyfnx61F2Z
 68ArgY7TagNI0qQ+O3VJOZC6VDH07v259QRJ05D46HDLH9FVPcnFfzY7eQE4yfdFVaoSL4Hexin
 UAQheANrUi2MJX0D+Jyw8xe4lAEmuRlGWF57tghVjfTWN6FnVZXUADp0m4O57ZG3Vc+Icw8W7m9
 t9SeSofdBxHXyXN4vosxAZRNFK8bqWCdOqMiX+193GvTVfQmZ4hFxAUyuy0Y/AOHHrF+1t5K2RT
 zEf1oi/vpjPKgDhLVLB85JL3VrmhK2lfb11tGp++6o5zmhEmSOh34t3cc/V5WMmLaRBtqWe12Yb
 a9UDpKOEITPu6yArrI1EXEFafNsXy27IDZjx95ODW+9tORiclp6k6XPsE9BNtGti099+qwe9N6s
 3NjxSdFhmEmcSviAi4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120086

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Applied to drm-misc-fixes

-Jeff
