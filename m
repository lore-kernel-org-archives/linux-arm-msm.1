Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797169260;
	b=1Zzoi9USTEHWqn09pTBJV1uLYPFR3C3+/4rHMQ0gv7Hj5RqufcRlkYmuhWINcHC/C71I
	 04QzbUqdIVuHPBlxy5cr+Evih+tTu4Qbc1vJPkzbvOHb5V+JcZRo8xr0vEs0xeCKNe+C5
	 CbxuCwm82ho1CQ7a0NWhds2a7qYtR2UvffwvQN6KInn12n1gDf3ksek+dy8tFhUmsVwJD
	 pBgt7f6U+kXdFtDydN6PuABM/V9uwVfFAjy7XKp2xAIY46nJ4jFhFhR1xMSXhIQ4B4EHZ
	 kawrU7knxWpttq7uBPBq2iXFTXEzSFLmQEal9E39YFFstKLyKBXfly+GLTjcE8HRZXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
	b=A1AG7dJZ6XWnm3qMgfUzeFo8GmZ59QRwXNpsJaBJjfwbRMKeGR5UB5FBEkx31G81TVwc
	 rw5W5mjCVvRp3sgcwHD9zsKyECVV0mNm+jJSwNBt8SADbUi1BqAbnC0IVOTSQkOFA/6CU
	 T1YVNmvt9IOzPOiNLWruxiG5mw84Wv/ZLof4jN56zVhX11aMb7Cq7Ka1JJxakHKLKjg6S
	 Yf4fKbDcLSuVN73sLoBkWdfXYcjOI9mcXWqOb4sc8/MU1XhxQkTM1fL5C3OaVsS6kcqk+
	 rMP5voYvWzRu8LWPBtYLqIO9k1G2LuE6DzPt+rCNP2Yz7kxpOxX7jFG1taDa7qzvGlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9yaiZo3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfGIPDPp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39929606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39929606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y9yaiZo3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SfGIPDPp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaeP2826413
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:40:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=; b=Y9yaiZo3hGcp76NI
	yHpXvzqxI0BsFd6WXPnHF+b9IG7NkQTVh08NuaoMDPh5pYAiI2JCLCk/ErUy7tPF
	8BkQAJaRzCAve75ifDj+woOb0jnHqpkiNSLYI6UWdzKvZQMQSIy+BzC3lwU3l/fV
	ZDF6DuSc3PbP84h1IR5tiBhYK1RTsk8+M52pEAHJ8c/P+f9X3VZ7yp6eEVS3w4kq
	2Sg+kDMyXywd1yw/lnn/Kw8iwzpdgLXJl02CReK9wcOzhb7XSNzRLCCJvIZRb9o9
	jL1oKh5l6M7R/W695Ov5TqyXH0yLQocAMm9n4MXqnyNx95L2yxExahOVSWYh8tSB
	5ZjKFQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhat2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:40:53 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9211d51dd37so61230986d6.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 05:40:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797169252; cv=none;
        d=google.com; s=arc-20260327;
        b=dmCCGjIzZygJCemBO6PIaDJMmOXLUmWK7y1cpkL0Xmg/IOu6j0NyP7QuSjxnPhLPgo
         ooTZU/lQRwOPFqFqGabuSeTyEFwlB7VwCk2olOHsFPcQMkT8oONZVgVyvHplNXW36Bgx
         pR8C9ah4VqLskGewXVPYjVGKuzvOeNmiFECKjg1xu1A5HjlsmSZvCttBSZGleZqgKkRK
         oKfC04Kejl2l4bqn4qpRN1Zt3//8XLEnejOdsI3d4h6kVyEVARLSRFkdyUCLUMRtfvO8
         y21AVWmO6Q+oUGpQqKkQkWFi9rDhBmEPeXYElbxnszzEbZHKNbpHtYDd9nKdNF3fXyfA
         6p0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        fh=omfoNYTd2Do35DDwuUDAe/P2GwrLcDzQOKotLC8bPn0=;
        b=DfVq0Fv6EOa3vB+DWrcusONFv9LbMsj3Iy60TGcCz1mLfNtmfbvtXc/iUyada+6Cll
         1vNIvMjtJBWVrKY3QV2IEgPWUxEwn5xr9U+ZpnObAvHL8ser9RSWoJNshTsccA82F/1z
         GvjEOyyAFdIR1GTp7bEBf/TNmtDpKQubIxXQlyqbUWTOfu9uPnBwqwI3so7zRYozV1lb
         MVBWHZtbdyePWOPDsRjbCc6SX+kVEN1bhF5BBUmBxDbgEJyeHrj078U6pXNMxflIuRRP
         QstTqdGgSTsF/saNXp77iLpuoMis9ltKdVIn5ycYcdLfKK7V+iKb19Jf0ekYKOoOwBJG
         Bxtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169252; x=1797774052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        b=SfGIPDPpBosmsW0grx7WdunC7PX5ezunQiAalxCTwK62vj1pKfFx2tEhZJ5DGMtAvo
         7JJVO+jMqGXzn3WV7OHbY6fm9aIwv7nQ69A5KD5Z0ZbKqA32Nmc4LKhpTvAIbIFMn8SE
         rXGl7PIYyBFxQ5K0A66e115E5E5nUOEdj2WzBn8yG6zdVhi+X0JusCeH0Bf5ZyasewDX
         elGghEV5/szlEeaE/Y1JtM5BAniaTTeUwx4OVFa4sWsfVo4Q9NJmx13dOKqwKqeSwCi+
         OoxVYg1s8SfsAH6AriyxEa/M+49bZCiKhJxb4uaZX7B0B7Ng97qtBGwZv5vKt6bW9p8a
         QzzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169252; x=1797774052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nvh3UFjIQJT9Tdx0OaGRqj7pNyBIz4pe/Cq5yZeRPIc=;
        b=fFKpB2U61sjrV0Q51g3T2cIGTHiINVwXmleHEZ4YTIdJjtGeRL0ynpnbIIc/mON3tq
         Ncla0/QtOC7xUR3jUww2GspvRSddSccG5LG3YGfpkPWaEN7KqoJAHs1XDyd9R6vRWgBa
         fTWWJ9yty1BRWvHCNdeOKcsIeVKzCyei30lR7abAS8r2pPJ/tl42zCrQim+ETDYeewQ+
         6pmiJQ/R432e2EOvmjdRGfKINNL7L8t7LYRjIdjZ/MvTrAOU4BKHNp/sm+2MyL7k/ENu
         Ie4v9nEq0pJ5vAquWQZ5uLU08kqtYzpPS6XUDyQyPtb7fwVOPeRS5ljOcg2vxvv7Bpj0
         6RRg==
X-Forwarded-Encrypted: i=1; AL+hErGDzStbYUIbA7Jy5oCz3r6qsEMjzOdWo3pz6WDQcV2kj/xCsG7adqGmCjYYdvfpViIzkvN5oG4qQvAy7fLt@vger.kernel.org
X-Gm-Message-State: AB4q+uFYtydn7NVdgDDRo6ayAjiA0TYsJBL1oEykOgxTEmfzIWQqDpDL
	3Ww0Jz/hUbZ0+GzN+V2OT0j7m1yNdUaoCB8SA3Gue2vbqeNZSRQD0d4h51k3++CexSCX+Zu1WZ7
	3oImwdIVe/cMBPwhlS6yrkUJJnl67vizJC5d7uxyoMZMBD20PvAKmq9t6deUhkDLbXNG4ZGThiS
	YRpn0rhKl3L0sHGHlCKtown3EkDIFusnegLECFbVRBysw=
X-Gm-Gg: AZFdTZfqQIavW2lrdxXGnzXDoQw4zyNHKBDfsyuEqe5bxk+Ow+dHgafbfmxJF/PIEXS
	txsF9C4yg9cuKLYR0SGI+bB8Yh6rGvt5QZkeLeDNCZkY3Ae7g5ghgb5BSt0fwG9lfWvjCilOkQ0
	GHBI2VDHZXxjgQ/71eHGNNjVEcpSuYqFnNH0qSECPY62a+jfKXTY2P98wHpEUwtBmvGqzTplXqI
	CBPwk89lZ+QnTKeNRgb4VnHheN4GNKsRraO5IDe58ZB85Y6Fr3kMhO8dO6s2BZpY17qItiipKvu
	hIwn9Yn9rC+QG2MnTMvn/CYz/rXijozUgz1GGQU=
X-Received: by 2002:a05:6214:5285:b0:91c:67a7:1373 with SMTP id 6a1803df08f44-923fc1aae41mr67127736d6.54.1797169252338;
        Sun, 13 Dec 2026 05:40:52 -0800 (PST)
X-Received: by 2002:a05:6214:5285:b0:91c:67a7:1373 with SMTP id
 6a1803df08f44-923fc1aae41mr67127156d6.54.1797169251771; Sun, 13 Dec 2026
 05:40:51 -0800 (PST)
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
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com> <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
In-Reply-To: <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 14:40:40 +0100
X-Gm-Features: Aa3M54p_bXOeaHZbriaU8U8mrcBqw65cumCGS-5rtijXBjh--XW3En6z2uV1b0g
Message-ID: <CAFEp6-0q-gQkvNQDJdG1qmDxRnVCbEwfX5GmCMv4_YoHT0LvTQ@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
        Frank Li <Frank.Li@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfXxxMHUbeGVRGT
 5Lvz3/2st74koPxtUtPZsebSXZbc/nq/y8qdVd2DvW4haYI8zBOZazm+wxjK78s5Be2Bnz2zJiC
 dDLlL3afJG3vqOB4SjZyinPubP+O6iJXDJFpAERxP0YKyIGl9y8Yv6OIuEVTMq+PmBuQIEnIt6n
 2NoXZG4FJ6FPmPpMkJdMm93gWcrGaRNr0HJo1SbY1h50ju72L8V3ixcZFg3m4qYsYh5RLzUiNvT
 WnNTp3WEx9S32Awfq1LPt/a2Z8x5a7WwYcSGOohyoeOFV0EZNXJH01+eUvI+Uuinwp+eIb8yQwK
 bU8Lgtq9RI9IIzwG8IwMGKKeJaMPAXQHnCIRuvO7zfEwaZkVfgxXf/bsbyPAxUHY+5TlNBtlZLk
 UW0CL4IduzPIMGWIFsYtMXiNAe8MUdmOKMji2iy/yzpcpSOoxs4R0fDFT3Xp9RyrRE9C5I3JJ5f
 rfZCc8b6qEVY4A8uPtg==
X-Proofpoint-GUID: ut5vhwe4jaRWVMmJa03s8ZDmlE1_Q5BW
X-Proofpoint-ORIG-GUID: ut5vhwe4jaRWVMmJa03s8ZDmlE1_Q5BW
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1ea065 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=0crbry5v5hbIC2MYcQsA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX1HgDSGMImDxR
 EO8Py83Vw16SGyF1bu+kyD+EoWKD1giU9mi5laJ+PNnwjxeTxtp5bzz/SkY+pH1afL6exohL33X
 m1tSYxBZwJ9YR3q4HNIYO9PBgzIAIXc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On Sun, Dec 13, 2026 at 12:03=E2=80=AFPM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 13/12/2026 08:56, Loic Poulain wrote:
> > HI Bryan,
> >
> > Adding a few more people from the libcamera/framework teams, as I
> > think their input and guidance would be valuable.
> >
> > On Sun, Dec 13, 2026 at 2:35=E2=80=AFAM <bod@kernel.org> wrote:
> >>
> >> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >>
> >> A previous commit moved all of CAMSS buffers to use contiguous buffers=
.
> >> This was done because on systems without IOMMU we need to guarantee th=
at
> >> addresses supplied to the upstream writing bus-master are physically
> >> contiguous.
> >>
> >> The problem is contiguous buffers derived from vb2_dma_contig will als=
o be
> >> uncached. This causes a massive performance collapse on some older
> >> platforms which wasn't immediately apparent on newer systems.
> >>
> >> Revert to the previous method where IOMMU is available. We want to ret=
ain
> >> the fix for non-IOMMU systems as the over-run is definitely a bug, but=
 for
> >> systems with an IOMMU which is literally every system since aarch64 we=
 want
> >> to keep the existing cached buffers since the IOMMU handles physically
> >> discontiguous buffers.
> >
> > That's not quite accurate. vb2_dma_contig_memops does not imply
> > physically contiguous memory, it implies DMA-contiguous memory,
> > physically contiguous without an IOMMU, IOVA-contiguous with one.
>
> For a system with no IOMMU it is obviously physically contiguous, anyway.
>
> >
> > vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
> > at all, it is up to the device to handle the individual segments.
> > Our hardware can't, which is also why this patch only programs
> > sg_dma_address(sgt->sgl) and hopes the rest follows.
>
> But we are disjuncting on has_iommu i.e. going back to the previous
> behaviour.
>
> IOMMUless systems are the corner case before 2015. When we have an IOMMU
> none of this churn is required.

I don't think the issue is really IOMMU vs. IOMMU-less. The VFE
write engine can only take a single base address, so whatever
memops we use, the buffer must be DMA-contiguous.

vb2-dma-contig guarantees that (and checks imported DMABUFs).
vb2-dma-sg makes no such promise, we only program the first
segment address and rely on the rest following.

Other vb2-dma-sg users with single-address hardware handle this
explicitly, ipu7 maps all segments into one contiguous range of its
own MMU (ipu7_dma_map_sg).

Scatter-gather mainly matters on IOMMU-less platforms with
SG-capable DMA engines, where the device does what an IOMMU would
otherwise do. That isn't our case.

>
> >
> > For MMAP buffers iommu_dma_map_sg() happens to produce a
> > single IOVA range, but nothing enforces it, and for imported DMABUF
> > there is no contiguity check at all... So a write engine may write in
> > unassigned memory past the first segment, which I agree is not fatal
> > for the host in IOMMU case (still a bug from sw perspective).
> >
> > So there is a subject here,  rather than switching allocators, we shoul=
d
> > keep dma-contig as expected by our hardware, and allow caching.
> >
> > My understanding is that we should set q->allow_cache_hints =3D 1.
> > This lets userspace request non-coherent (cached) memory at
> > buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
> > then let it handle the cache maintenance operations.
>
> The LLM suggested this to me as it likely did to you but the answer
> "churn userspace to deal with a bug we introduced in upstream" is wrong.
>
> OK reading on a bit I see you don't suggest blocking on that.

The performance we had was a side effect of relying on an
unchecked assumption (dma-sg buffers being contiguous), and fixing
it exposed the cost of coherent buffers. The proper fix is for CAMSS
to enable allow_cache_hints and for libcamera to request
non-coherent buffers when the CPU touches the frames.

But I agree that from the user's perspective this is a real regression,

>
> >  From a userspace perspective this makes sense, it's up to e.g.
> > libcamera to know when cache maintenance is needed. For instance,
> > if the CPU never touches the frame (passed straight to an offline
> > engine or to the display), there is no point invalidating or
> > cleaning the cache.
>
> Right but landing the change in -next as is requires churning libcamera
> to unbreak things that work for users right now today.
>
> > So I think the proper fix is not entirely Qualcomm specific, the driver
> > should enable allow_cache_hints
>
> allow_cache_hints is a separate new activity not for -next. I'll post
> that patch, I simply didn't do that _now_ because we are close to
> release and the priority is to unbreak userspace.

Yes, my point was mainly that the issue is more subtle than it looks,
and that we need a proper solution, that could be enabling cache hints
in CAMSS and having libcamera request non-coherent buffers when
needed. That would also help other non-coherent platforms.

Regards,
Loic
