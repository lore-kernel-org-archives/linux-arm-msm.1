Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797152205;
	b=Cnmc960sVsnfH8bMbrLKJ9EfHxwy4Ilbn9sfSt5R73OeM0I8BKeO6Gt0uoC/Vza3sK4/
	 HDtxEfid3hpCrMUy2cX/9a/IX35wcKTN/c38S0n3V6EKnbjxhTnO8m+w2wkV922T4UPEz
	 LGiKbrS7rWvSzbORUaIVh7iQ4mg3y+iDlC0TxcS97N/dfVXX/4PMtKsj/CsRTLzk04cLI
	 bQm7Z3OhQ+PdNu4efiwE6eqDl3b5kkOwSsuTSK1EsCMmw2Oga+5h5zkh+tDUhK/6Vcsx3
	 +9vzbRRw6IX3LIx9HtOfkT8gqYA67nbzsGZ1mzFrpBzYgpr6tg2c5nvLlfqLQOKgR7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
	b=cHL4PkO4B15CIzscxmUVBHLHZXM9hhrv4cZ0Zvdt7Z9ToeaASHIWS3Ezgp/1dKPWYFzC
	 wZK9e/bK7WyDIfMXQbI9GdNJ22yaOluQ3NgY6PcO9VhzRMSsqkhkBaX0m3NkmjXn/4pRo
	 7D+TQebrKfkIlhwdu1AqwfRC9Up4V2e3+i1bVdXnTd6Bb7SCZV3lYffM+Cv52wMtoa2tS
	 DWm19+sdwfVI+YU2XDtjEzRrN+QvBA4fDV08nO/piyxR6IHvQ+jfhjdFG8N6oIWZTJVki
	 /x+k7E+KP2NLFSfwxBrcr9PROdeioRpPnGK2XjJ1mh7XOg5NT0aA5TUToiGT2AtXFHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mva2S6C5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36265606A32C
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36265606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RzFW1AqN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mva2S6C5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIanFb3103872
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=; b=RzFW1AqNkB6o+m9i
	E26zmiuiS2WpK5/J6Ty/C4Bt/XC7xrg+vlWmLo9EnlXbejqictPbY32f73OAEozc
	wTXi995UFMFaqxBjpEOagHa0HRKUB5ktNT5UW8FlpMsETACzRcP4lLsBr2FPkx4E
	GUHOB0Ey5zG24ljlckAKcdC3j1vbukqErcYMKibAWLGw7dGDdhWJuqliCniBEfE3
	XwdGGhLIv7bxw17FNVvdOjZ1iQo3HqG1wXpI7fzt0GwZ8nf1nEU2C/WqzbJn2pnc
	Z/11vmKyk7EfzYDNI6QkUNU/4r+aAFIZrUBgNcyizpIIcLOEQbpTpXXLrNxtOJiX
	F56Zag==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjntcaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 08:56:43 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e4dso3483637b6e.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 00:56:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797152202; cv=none;
        d=google.com; s=arc-20260327;
        b=sRQDuPhc4x1IvRQlO2GVU5ScSJfXw8EE0opnKazeV7uzpdmXy7deTJn6AyUjJrrmTb
         sBP7DU5QyB/tPITI8e+ssSY6ChMbW+PJq/geEv8HJj0vMYQzauJcxoFHeQ1a6+XNjl0D
         PaHYbKRT3keeS0djrf4HlgFUvhFLB1L8ItYL51dmUhPHyXYHucmXU4PgDeqRtXEWyHA4
         ItkSwT/NhaFxUnktH/HJRNbdeWvK7PKEOVpYfRhhBsFgj+lHnoE7ZRoqNiwGt3igV0vq
         wFGtN9upKQQ0knyCOMqFj7pS0BKjWzgJtHaloA6SEg4pq0Lg8nJ23Ld/ZEb2bCu+9krX
         KAjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        fh=6PDjTr7AgeXx0LF6k3Wz0wam9Gy05lC/z8Oc9pu02KU=;
        b=OEbe0ul88EhoPkrQrMzzrWBObIf4Kn/IDIuOxia9N6+MRSBqHC38djZdR3/RANHSBS
         NfYhxdfbCzh1I4C/MqCDVLaE5WpD/fC6mpR6KXAVZablQQzpRwoyXIfeVjO0sJp5PKXI
         l4ay6Gfs2sVDOv28dWZee6VqHXgTi+v5I5CJjxaLgNb8axdr/rV58QNnt4Wz8+5yZ7u2
         fx4Xiy3wD0di/GIXTk2rMUbWOWpjserfv4U4M8/F9lxoS+g1vgqbz/gFmRMp0nQA9UrD
         wdiP7rlXfGh1cOJVRTmAFkGYvwviw7nQd1qbfbyTbL57hpuiDZpi+SLcEANV1m7v6Jca
         XbyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797152202; x=1797757002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=Mva2S6C53R/YKLeDXSlSG+U2ivDAPEZsMvAVErbPBeb8PEqAEyXUwRVdPL1nDF34TZ
         KDTPXP7QZkQpg8WoVer/yMksvS0TG456X0DfrFA1evD2J1/qv8z1PZmFjBqp+OOm8ph5
         0rk7vRHGS6hIPwGQXs3dskTTbEiDUYwxRO1YrnUSgvh13x/+YQPEexa44QXDOSxQ7tEz
         8KScEl+6vCXLjWkNQRnNL16C2MO+NmEKniX1ngEDnourzWqy+M4snvLQihzkx3Mhia/W
         9w4efUNW3IDusVt6R1hSYWyn1elncIqB7a7quJfG1+lV3nWb4UivlrAxPVmK0XRs2Mao
         60Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152202; x=1797757002;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bN3pEKJ0cln/PNoPmhTJbWN6M1T5MPcTu6xstzVorjM=;
        b=unpA0dn3ujuIBTufkFA3QXVUHZkTY08u/N1t3vs0R0pAR2SJmFYulgHMcLOjjShgQ3
         hEXyqq6dMX07cqYkVIHcCUPmLw/lhIear16XaM8Ws55fwsxJqAL/aCIHexKpxZQz7JJw
         JrfF0FKYDzOv6Fi0NAYDI0Pemj6RXGZMXliy1b34sWcwfYG/8gAQiS5FXYsrz6Lep1Yn
         tJBrxjIgmWIQfNRjiTvIlu1C0vVtZsYniusdGO02MUua+QuwEl5b654Q+MecrwQrFbCg
         BKztrFNVPQU/7NWzo+kb2hyi5MT5VvR8ucILQxtkpmjfyXzKEVcvCtd59UGYi9EnnyVa
         ZWmw==
X-Forwarded-Encrypted: i=1; AL+hErHFhoH5NJswXQJVWlLOaYkNOvWyOpuR9er/FOuMzeKtf5KoLpas/8ikcfBBoYhsZVcFtNr20FkWjKcY7XCS@vger.kernel.org
X-Gm-Message-State: APuU4Z+hXEGqdob3mx+l7icc+cDKSHTd1w6/A+SJjmnZzybi0gGztP+A
	O9a7D9Gs+f5gtSx9UzJyOQa+tSfMIhdZWm2ujgimwH4CNaIE/5gHgqYXS/p4KQ+aKA102UPOk3c
	vCIXOX29EEXqQ3d1TN0M9dbilcI8OJE00HXA6/ZF7Juvw3d4E6uIIqN5HKIx9zcd2jGJ+ByvPbg
	BDe/g/xrxXVJXjGcO+TAzBjYLyqVZ++tnK38HGUWNEOos=
X-Gm-Gg: AZFdTZe5ANubsvKlXX3IdZfTMnBhaQfgY5dc3g2+vj2pb3y3XJ/fL1ctxgD4hXZlW1R
	aYgcWJXFnRC/6Xo3hQu1ZEs5ylEs3l6Hkzzl0ds7JwFrUh+KW2cb1yyi6KOk+BykYjiAUotrfpW
	8qLxDO6KTe3eXrHfo6sEgi165xA9FhQ3MEvENYG6wXN+Msi/iE9p5MijzEbS5RIPZ8zgeO10MZu
	FaNIIZnJnzKDHL3N+3EdoX9bJ4qaEWz9la7qX4WYGDXGDcYOTt3zHok5eng1z8C2c3wohioYEsB
	JxkKaHSgvp5YTXtHxKfNMO6DGGsX0vepONFt9Tw=
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id 5614622812f47-57fe97ce3e0mr4611665b6e.9.1797152202520;
        Sun, 13 Dec 2026 00:56:42 -0800 (PST)
X-Received: by 2002:a05:6808:2393:b0:4f5:e13:95e2 with SMTP id
 5614622812f47-57fe97ce3e0mr4611656b6e.9.1797152202074; Sun, 13 Dec 2026
 00:56:42 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
In-Reply-To: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 09:56:30 +0100
X-Gm-Features: Aa3M54rjYGq-3080B0FeE5VMwVEbkIIvuvtXVpM_8rtNMMQJ5C_WJR-liUV6_6c
Message-ID: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX4TPlyyLpYISu
 6IG94G3dCZ5ACwD+GzNKRxVl973WJSbMH505cIWdVxr4Vead703/HgRuU5+vcmAx7bJorMFCgty
 LsLyMASnQJoOEaCtXYWR3HrNgpU/YbMZnTxDlojazfBI/J1tzWqNvQHd14IXz44sw6KInLql1OS
 S7OXTdzW1DI5OhP8KHrVMRD9IvrBLsMiTOm+z68Vw94UsJzVaKJFUKTIDo73mYFc1mCVAui9fFH
 VKEoJ2ldsSGqH2mMO7tEEWEEp13jpRsZ1e7ycNtV34HZtfz0oDAjAOne4iqRKEmdJ8r8ezm/7De
 SK7SWAGln1WMbzZKDsn4YMlJUiSBskNMW1SjvvesSVid7ETI5fYFDJ8hXBOO/FG6TlGzZKNHS3O
 flfC/+NpDXy6Ip4iMIPqBeacoS151hGAcC7QhcSbIZLBN734KK2NdD2TGZ2aTgLKg70TJU6cSTR
 Ec/u/ygCMgxM2LJaYQQ==
X-Proofpoint-GUID: aRJ5T4SfxOaJXVP5i_P7hPLLGDXXhkSP
X-Proofpoint-ORIG-GUID: aRJ5T4SfxOaJXVP5i_P7hPLLGDXXhkSP
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e5dcb cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=RElRddnkzZJVTFZSb74A:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNSBTYWx0ZWRfX0w0fpcKmomzL
 Gap9/nKQTTGmCi/zuvSbvcGewkYBS331RWh/Awuka6tUfhqmv7PCPu01LlTQhLx7RXc+9f46zFc
 IfaLR41Sj0IwjICfZQSkN8NULzTnyag=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130035

HI Bryan,

Adding a few more people from the libcamera/framework teams, as I
think their input and guidance would be valuable.

On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.
>
> The problem is contiguous buffers derived from vb2_dma_contig will also b=
e
> uncached. This causes a massive performance collapse on some older
> platforms which wasn't immediately apparent on newer systems.
>
> Revert to the previous method where IOMMU is available. We want to retain
> the fix for non-IOMMU systems as the over-run is definitely a bug, but fo=
r
> systems with an IOMMU which is literally every system since aarch64 we wa=
nt
> to keep the existing cached buffers since the IOMMU handles physically
> discontiguous buffers.

That's not quite accurate. vb2_dma_contig_memops does not imply
physically contiguous memory, it implies DMA-contiguous memory,
physically contiguous without an IOMMU, IOVA-contiguous with one.

vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
at all, it is up to the device to handle the individual segments.
Our hardware can't, which is also why this patch only programs
sg_dma_address(sgt->sgl) and hopes the rest follows.

For MMAP buffers iommu_dma_map_sg() happens to produce a
single IOVA range, but nothing enforces it, and for imported DMABUF
there is no contiguity check at all... So a write engine may write in
unassigned memory past the first segment, which I agree is not fatal
for the host in IOMMU case (still a bug from sw perspective).

So there is a subject here,  rather than switching allocators, we should
keep dma-contig as expected by our hardware, and allow caching.

My understanding is that we should set q->allow_cache_hints =3D 1.
This lets userspace request non-coherent (cached) memory at
buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
then let it handle the cache maintenance operations.

From a userspace perspective this makes sense, it's up to e.g.
libcamera to know when cache maintenance is needed. For instance,
if the CPU never touches the frame (passed straight to an offline
engine or to the display), there is no point invalidating or
cleaning the cache.

So I think the proper fix is not entirely Qualcomm specific, the driver
should enable allow_cache_hints, and userspace (libcamera) should
request non-coherent memory when it actually accesses frames with
the CPU, e.g for softisp. The same issue applies to any vb2-dma-contig
driver on a non-coherent platform.

That said, given we lived with the previous approach (incorrect
use of the SG list, but nicely cached buffers) for a long time, I
don't want to block this fix. It would be good though to mention
this limitation in the commit message, and to add an inline comment
saying we rely on the SG table being a single DMA segment, or/and
even enforce a single segment test from the code?

Regards,
Loic

>
> Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> Cc: stable@vger.kernel.org
> Reported-by: David Heidelberg <david@ixit.cz>
> Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ix=
it.cz
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/camss/Kconfig       |  1 +
>  drivers/media/platform/qcom/camss/camss-video.c | 20 +++++++++++++++++--=
-
>  drivers/media/platform/qcom/camss/camss.c       |  1 +
>  drivers/media/platform/qcom/camss/camss.h       |  1 +
>  4 files changed, 20 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..1a879c65ca70a 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
> +       select VIDEOBUF2_DMA_SG
>         select V4L2_FWNODE
>         select GENERIC_PHY_MIPI_DPHY
>         imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 678d1cae8daec..8b0c20e4f8f82 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -14,6 +14,7 @@
>  #include <media/v4l2-ioctl.h>
>  #include <media/v4l2-mc.h>
>  #include <media/videobuf2-dma-contig.h>
> +#include <media/videobuf2-dma-sg.h>
>
>  #include "camss-video.h"
>  #include "camss.h"
> @@ -154,10 +155,20 @@ static int video_buf_init(struct vb2_buffer *vb)
>                                                    vb);
>         const struct v4l2_pix_format_mplane *format =3D
>                                                 &video->active_fmt.fmt.pi=
x_mp;
> +       struct sg_table *sgt;
>         unsigned int i;
>
> -       for (i =3D 0; i < format->num_planes; i++)
> -               buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr(vb, i);
> +       for (i =3D 0; i < format->num_planes; i++) {
> +               if (video->camss->has_iommu) {
> +                       sgt =3D vb2_dma_sg_plane_desc(vb, i);
> +                       if (!sgt)
> +                               return -EFAULT;
> +
> +                       buffer->addr[i] =3D sg_dma_address(sgt->sgl);
> +               } else {
> +                       buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr=
(vb, i);
> +               }
> +       }
>
>         if (format->pixelformat =3D=3D V4L2_PIX_FMT_NV12 ||
>                         format->pixelformat =3D=3D V4L2_PIX_FMT_NV21 ||
> @@ -712,7 +723,10 @@ int msm_video_register(struct camss_video *video, st=
ruct v4l2_device *v4l2_dev,
>
>         q =3D &video->vb2_q;
>         q->drv_priv =3D video;
> -       q->mem_ops =3D &vb2_dma_contig_memops;
> +       if (video->camss->has_iommu)
> +               q->mem_ops =3D &vb2_dma_sg_memops;
> +       else
> +               q->mem_ops =3D &vb2_dma_contig_memops;
>         q->ops =3D &msm_video_vb2_q_ops;
>         q->type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>         q->io_modes =3D VB2_DMABUF | VB2_MMAP | VB2_READ;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index ddf85e1b8ceac..3c47136da246e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev=
)
>
>         atomic_set(&camss->ref_count, 0);
>         camss->dev =3D dev;
> +       camss->has_iommu =3D of_property_present(dev->of_node, "iommus");
>         platform_set_drvdata(pdev, camss);
>
>         camss->csiphy =3D devm_kcalloc(dev, camss->res->csiphy_num,
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9..bf823b2bbd8a8 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -145,6 +145,7 @@ struct camss {
>         const struct camss_resources *res;
>         bool legacy_phy;
>         struct pm_qos_request cpu_latency;
> +       bool has_iommu;
>  };
>
>  struct camss_camera_interface {
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> change-id: 20261213-contig-buf-fix-cced00135b79
>
> Best regards,
> --
> Bryan O'Donoghue <bod@kernel.org>
>
