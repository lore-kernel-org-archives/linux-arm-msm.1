Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838202;
	b=skYddXUu2JtiUF+8CE6ej68QS9kIEVGGNgdN2LzTyQKH+ADOazrH0tFu4VIfV+VpAwB7
	 JPbHB6EKR3px2NWcc00hPu/PoAakVoymOM1jrQo4OYfWxKWVPOy9cBW63iof4W7L+SuTy
	 Omo4V94y4QTgJ9bY6m36RaR+iSUjsMux7p/zhrTPdp+1nkKLNn9HyIqmSHoDbgMBXrW32
	 59UgCtsqR7Ns6pebm8VMAdv5Y5BkAgIcrj7xcyPXPpUlxSNgCD2AWUFqabRleUPTdCyOf
	 ulu6Lbi0kuUZCgrFpPILf1SrGjJmBfIDxRACEq6LW4Nk7STmkrdEeBY4fF5v9oJZviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838202;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CYe8qds3q5PlhXw9z0nHylWCLUvA66Ac4AMHO+Z6sG4=;
	b=QjBJ7G91u4SYeJgpYsn8J9FtaojoppKCW4L7ceq21knQIen7Kg8/Z+bawqIVUe7hvt20
	 lzneWCq39tI5m93AnWYmNLqweRdvv1LD/hcKf5YPzLkqoLQdyAphrRjW2Ld8YbJ5xudGL
	 HuSeOWdJ+2i0yevKp5+laLdKTSo7lOUBTCaiB+9RZAcxJ0lE0KUF9FBadM6ww0gVHyub9
	 1DfF1uX7Mp50F0oFwSR5/ucajxe2vJULYAOgDsYTc9iRO0g+PUVUy8UCGeb+CrqnoNPuu
	 gth98bxM2mv5UXupHuGFSTD/sUecMPp4PLYXX7hyCUq7PeEP/fZI2d++0OFKUVu4XMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8PLb44Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DegTSXrg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1150606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 17:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1150606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8PLb44Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DegTSXrg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FstNn725258
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 17:43:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CYe8qds3q5PlhXw9z0nHylWC
	LUvA66Ac4AMHO+Z6sG4=; b=S8PLb44Z3nqSuIRdx8Z6YF9DkA2yxRCwKXN16x0X
	/12wFYPIrMPKyAlgdcvNfa/zUYa/XpqVR2T0w1TR04fAMnN09PUY2TRPGsuZuW3Y
	uiTu761o3aYOeK+7a5CsirSl9mGcqGjeuLfGEPocN9r4LWQ/5QUN8Uw7TZw8t7Wb
	22H2FO1ikcgU4zwvalKyk/vRgBBlFQQ9vXNtPZA5ZZkMaN4g7t31PBmxL26pWInx
	x3wqKdEXhrkgv0b4I5+ylMmXynjsB7ym9MVfUEDn9lL0qq1i/XwoKw9COVv6uSpJ
	RBEzi+duqOFdwufH2txRA6/j2BmF3894EWsNDn1FSkdYBA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5919pyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 17:43:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso17616985ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796838200; x=1797443000; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CYe8qds3q5PlhXw9z0nHylWCLUvA66Ac4AMHO+Z6sG4=;
        b=DegTSXrghM2kSsxF55VturoGSaYtXRx27RKXZXMUrceA3HeX/iSAhhk+9KEnzj6V2M
         IbaoUKvMgxnUAefoY0XIfjJn7lYWXBYZxwiwIQQWAJzgOsQVTLMFF2zn/SouSw623LLd
         IGeRzDfmGkM/+Oah+8H6FYXGuXw4ezrRh8XcopnwvK6O0fXaqkCeGHOz7vPcxBwW4WC3
         0jPZAMyVyj7K5nG7Z6DBo0K5nd9+y8+JNvStVjbJzVnfhvO39OfU60rhMLNVFSwbDsN9
         w9oMexilJX9n+Wuo5velzYsrdta2HAdI9vpIs1lPZz4iFLZOCKYH+JfHfThnmCHsUuNe
         sbpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838200; x=1797443000;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYe8qds3q5PlhXw9z0nHylWCLUvA66Ac4AMHO+Z6sG4=;
        b=NLPJZOYSxLtOIoFGy97YYIHEvZSCN4HRkq1DPIoJOuPxtHO46n6SVal8KRZvjibbn2
         TSUoxZtmHLZGO+W1TYqpu9dcK1S+TJAdTuf1UEWHObwSIOwO/LSokccOEGhSJ6yMu5WV
         NFk0LmVxaSJodBLrTcB6g9j46EcJzKhxM0ojB27KPPlAnPg3VvjAfoNuEFblbFs88VOI
         RorEwRDnxQ6VZnophxWSmU6omYUr+UlBGTndl7vWT5bLutTxvA/74stNeIk94PB1t8ZY
         cl0EXtxsBKlDAAqqI/qCThA1Yk58bjGmYZ3OL3L1MPwXYNr2cFRGMEXH6xp71RnlgQW6
         gUZA==
X-Forwarded-Encrypted: i=1; AL+hErGsffaSMYqqY5aOVh1wP95sZQTrir7plunJLKUbG/f8Ug8cIbntBuks0fIPGZ2faf+cBMm0Z96SUefismBo@vger.kernel.org
X-Gm-Message-State: AB4q+uHtL67xioKlYrdGXaldUM4vmvpC89mAwhhHSXw4eDtg9yGaGBgA
	4wm7jsn4jDbCwiQDhqHJzkfaUXRMQ+5nPqQF9ohfDzHvsnuMaKW7tdRA8tpVhKh3du9+zRfI0IP
	O9KXSTs6mhFGHiBO6x4LYdYVhz43SaN28S2KmhMBDsSXlYebc4dL9IZ/ywj0TC28C7nn7pVq9wK
	/f
X-Gm-Gg: AZFdTZeYB0wkhfo8p9oTPzEVXWwlw4lws21QYo8UQQlTRy9SqpKLFV3e6MgQPKhFbrE
	+hvXUXl1hqVWHrSXCVukGohbOus2i6iEFTGviJdihcU4kJt06QWTg++d+jqdLHo9WYtqtze2R9x
	3p07AAT5Zq3s37heum9ts8CKtyiC2Xm1AKNyBoVOGwKParq2V9EUuGYEEFOYxxhqXuw4BtWZzKR
	yk+E549DzP/93oTKPZs0bZHPwl6dKmS+fo8FBkp6K9PhQIWS/SoKBOCaXXHK64jlwJgg2N+APyZ
	D6xZpe8CC+1UK2w5sTFYIEKpL+AdGOrghVp4aT7RwCtB2T1TWjuW7RQp+NYO3MEJEB03SwJY4f5
	lytt9zVlAEgj7yIBw+CnBso3nHz16+eF6Unho+qYtv7JOESKSZTphz27f8UzxVSZqX9vPF+ayIw
	==
X-Received: by 2002:a17:903:988:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f42c3f99bemr39020995ad.14.1796838199900;
        Wed, 09 Dec 2026 09:43:19 -0800 (PST)
X-Received: by 2002:a17:903:988:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f42c3f99bemr39020755ad.14.1796838199325;
        Wed, 09 Dec 2026 09:43:19 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5a38sm20976355ad.19.2026.12.09.09.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:43:18 -0800 (PST)
Date: Wed, 9 Dec 2026 23:13:13 +0530
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH] remoteproc: qcom: Fix coredump segment addresses for
 relocatable firmware
Message-ID: <20261209174313.77roepickpijc2xf@hu-mojha-hyd.qualcomm.com>
References: <20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com>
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
In-Reply-To: <20261209-adsp_ss_dumps_parse-v1-1-b8025d44d9e7@oss.qualcomm.com>
X-Proofpoint-GUID: 1AbafeQXF0tc60Zl4HdufyVl5LJf8Qol
X-Proofpoint-ORIG-GUID: 1AbafeQXF0tc60Zl4HdufyVl5LJf8Qol
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b199338 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=OtMRxrn58vhcvaz6PuQA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NiBTYWx0ZWRfX7W888cv3KYJm
 oOP5LpKSKmOfeM+nfFP02EVqeASY5lEy6blmE61Z1FKZYEuUSysRygqAyA//kQ1If1jSY0nFg07
 hXR8oSJnE0GcTS4aThuD3Go55py8eDY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NiBTYWx0ZWRfXzgm2mANbgHH3
 PfwLwE2Ro9dMFhwZrskBl2KCtlbq4br/8iz40tALLl3JWdm30Q+Osb/YGv6ieTxPiYy8UddK14k
 Hg+wCOrWjJu99C+A8+M4vmbNDRQJNqYGBM23bqbw996B0cmJxB4LxVO90PZ4mFeScXZGiUWL6dB
 YU0lf26EzDszx7zKWbXFO7brM3DfjV+4aVCG8+/Uq/NyqEzhEoJMuHUfeQimK4WS+90dpC/fl+w
 nCEdQL8H4KJomPHWrvMhefBMcvPjOvU7KowuwImeaz4+2gKiyLAZDD/Tf7y3UUyosjYe6qc78T8
 AI6gGE6jM9VcRUtm7hV6XL/QFe3gQ2ejpCMAyau4rrCv28BEaDq/xQodtMbNaObkB5aGKNPbAuf
 0mnToC6GKM+CFH2EBS4c2jsmBc7yo5/ucUgkz6wHM3yeYgUx0fVURqHerV5albR8irDGs69oFMI
 6lBfMG5SXS0SGbNOyMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090066

On Wed, Dec 09, 2026 at 06:11:16PM +0530, Anurag Pateriya wrote:
> For relocatable Qualcomm remoteproc firmware, the ELF program headers
> carry link-time p_paddr values that only have meaning relative to each
> other; the loader places the image at the carveout base (mem_phys) and
> each segment at mem_phys + (p_paddr - min_p_paddr).
> 
> qcom_register_dump_segments() currently registers the raw p_paddr as
> the coredump segment device address. The coredump core writes
> segment->da into the p_paddr and p_vaddr fields of the generated ELF,
> so when the carveout base differs from the link address, the dump
> carries stale link-time addresses instead of the runtime physical ones.
> Tools that map the dump onto physical memory then see every segment
> shifted by a constant offset.
> 
> Pass the carveout base to qcom_register_dump_segments() and register
> segments at their runtime physical address, da = mem_phys + (p_paddr -
> min_p_paddr), when any loadable segment has QCOM_MDT_RELOCATABLE set,
> mirroring __qcom_mdt_load(). Otherwise keep da = p_paddr. Since
> segments are now registered relative to mem_phys, change the da_to_va()
> callbacks to subtract mem_phys rather than mem_reloc so that segment
> contents are still read from the right place. da_to_va() therefore now
> takes runtime physical addresses; the resource table is parsed straight
> from the firmware image and does not go through it.
> 
> For non-relocatable images mem_phys equals the ELF base, so there is no
> functional change.
> 
> The wcnss and wcss drivers used qcom_register_dump_segments() directly
> as .parse_fw, so add small wrappers to supply mem_phys. Apply the same
> fix to the open-coded equivalent in qcom_q6v5_mss.c, using mpss_phys.


Too much verbose..

Can you please reword this commit message as and fixes tag as
well

""
    For relocatable Qualcomm firmware images, the loader places the image at
    a runtime physical address that may differ from the ELF-linked base.
    Coredump segments are registered using ELF-linked addresses, which the
    coredump framework writes verbatim into the output ELF's p_paddr and
    p_vaddr fields.

    Debuggers rely on these fields to correlate segment data with symbols for
    stack unwinding and variable inspection. With a relocated image the
    coredump carries stale link-time addresses, making post-mortem analysis
    produce wrong symbol lookups or fail entirely.

    Register each coredump segment at its actual runtime physical address.
    Update da_to_va() in all affected drivers to match the new segment base.
    Apply the same correction to the MSS driver, which open-codes the same
    pattern independently.

    Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")

""
>



> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_common.c    | 44 +++++++++++++++++++++++++++++++++----
>  drivers/remoteproc/qcom_common.h    |  3 ++-
>  drivers/remoteproc/qcom_q6v5_adsp.c |  4 ++--
>  drivers/remoteproc/qcom_q6v5_mss.c  | 23 +++++++++++++++++--
>  drivers/remoteproc/qcom_q6v5_pas.c  |  4 ++--
>  drivers/remoteproc/qcom_q6v5_wcss.c | 12 ++++++++--
>  drivers/remoteproc/qcom_wcnss.c     | 12 ++++++++--
>  7 files changed, 87 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
> index 5294e327f158..eb387b9a808e 100644
> --- a/drivers/remoteproc/qcom_common.c
> +++ b/drivers/remoteproc/qcom_common.c
> @@ -287,17 +287,32 @@ EXPORT_SYMBOL_GPL(qcom_remove_glink_subdev);
>   * qcom_register_dump_segments() - register segments for coredump
>   * @rproc:	remoteproc handle
>   * @fw:		firmware header
> + * @mem_phys:	physical base address of the firmware memory region
>   *
> - * Register all segments of the ELF in the remoteproc coredump segment list
> + * Register all loadable ELF segments in the remoteproc coredump list.
> + *
> + * For relocatable images the ELF p_paddr values are link-time placeholders
> + * that only carry meaning relative to each other; the firmware is placed at
> + * mem_phys and each segment's actual physical address is computed as
> + * mem_phys + (p_paddr - min_p_paddr).  Using the linked addresses directly
> + * would produce a coredump ELF whose p_paddr/p_vaddr fields do not match the
> + * runtime layout, causing debuggers to map symbols at wrong addresses.
> + *
> + * For non-relocatable images mem_phys equals the ELF base, so p_paddr is
> + * already the runtime address and no adjustment is needed.

This is not required. Code is self-explanatory.

with the above nit and commit change rewording change..

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

-- 
-Mukesh Ojha
