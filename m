Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240350;
	b=sGmmcV003EPPp1GssjHHnUka3pJlNyq9uiOOIlEf6AGN2Nslgk86eBAsMoHHmRo8XuN5
	 hSh/InzVtJp0L+7NeadasHiuv5aagBTpv2E4HHCylNp1Nw08sbXhrfJQ3gwG2Ee6p8qaO
	 3+EtaGGYWIj7x5RHaJLLkUbUT9KHBmzq1RyqfcR8BcaMZ4rHpu2Coe11T2ItHln7ViMXl
	 UYayOTkLEzs/eYlFiGUq5KK3YaNQ+wD50pjXTTvtxLHBss16534T5FTXrqdxqory7sQzm
	 2FnZ6RMJefh3SwJ7A718jX38279+AKtOh6qhRC5M8aqFTgAoS8CgxHYiszeadfG27zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
	b=xuoF37i8EMV06x57csTabxCLp3mDPhgvrUhXAVZCArZmYCqBJ4XyAmcV7QSVBEUFIz80
	 1FVk1OZGVrXXWU+P25zM1ww64XdJGyKaN8Hjg3evmNxMvdQn62SGybper2G8lESHmU7ou
	 lWiXzk1TeKeUlGhTc3o1CAGrAT+6kJg2BpfEc3zNy/2ohqsTDcQa3d1e/5LY9QigGM6Aq
	 IWd5SMtsXwlmwdyLq2sTcUc7hfsASFTTQgG4vHrWpTHM5x2MRww1EQfb55T5BOjs/6Hd4
	 ie5nGOJXiShAsK00sZGLlZnIH2wft5UH/cHCmTgAEPyB5bdz5FQ7z81L6SfSlCk/o9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0BB++mQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjdmoQh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94DE606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0BB++mQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjdmoQh8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UsrV1068714
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=; b=b0BB++mQIOE4VHUL
	2lQmozicbamjX2pKq72jPvtvZAto/m33yT8484BlIoDrWnOj067Pwk+Y1E/1DHC5
	gvZy5JXVXZLhkadq9+32GYeUhYcBokFtY9zkVkH6E7e80/oaRMuXWJSOdgAPgGRB
	d+4hzFpXvPQHs8pzNdIxV1aWmJjTzgedFu9Ub7yIKCE7CIQGPSxPzkit4bQoFYjU
	i+M6nruvFYt9zDMEPybOtiJ86PGnHzS1j1jIGENO/Fs3z3YoNG228ucbQuxRzaME
	keHdBqaf04adnBE7SeGF81Xq0w+WjphCRQXWYZh5eNYqQidBYCYTXjoeuEZ9OpUV
	8wPawA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt5amy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so440486785a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:25:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240348; cv=none;
        d=google.com; s=arc-20260327;
        b=S4bgLI5f5rUiu/lI7dTsxcy/NnFG6S6OX3HjdrIgElIXdbC6h5QoIxiGkyC38h/BgB
         L2ZU4vaLsarfjqadKJj7+TDO4SFWRVGu8FZBjj5Ep/C0kmp2otbnCfDFMh1rWn9Kk0FY
         TAjFcJXP4LnqsOAAInOODr6D2dqJxMfyBGj4AAIpOR8T1oSwCai7LfubodKj+s5Y2/yB
         qnzv+n5Q0j/v5SzCOa5DjF2ysJmwuwWcjh4LHwvJpovLLVLwdr26hQoxRZR9ZlLJ/ZGo
         qNm53xMNmEX1V2ux16s8b4GGPoAxb/Lhoqte3KGbczzDn3HzT7Dx8u+KUWFyRzB1DnHe
         kaVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        fh=/vEMu+8p1eY3xe4MlmV2rw/xaPQnDqdA3ALaX7FkpZI=;
        b=Kped5YJYES1o3YqseHXdjr+pCUBOGONt5bORooymogq+8zHkqZTpyBOwAgqcwBN6b7
         hZkHlPFWWA/WTR3u/uPOOR/SF8vfdd8RkpQwA8TiiJNXUcedO6avQiUBB0AHwnKMmdYL
         2JGSy0ERlX4TAxjyb7vS3RzDVcLjrw0GttEu63CKhT8yt2g4A7xO6lcl7ipXjrDZ03PV
         y0v0tdYH1ZZVQBfRgJ0NbHLQssB7DxgTGEcK+XPVvt9JPwk+O+7FeSeg/rBAbXobSk5w
         ralw1ia76azRyMqQswHAbt+xxbRyJRgnCrVA09smUE/1apU02zfb4cCW6BdW24Hx2Aee
         C1dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240348; x=1797845148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        b=QjdmoQh8l2q46Mf9td4mmAobtxYiy9W1BPEFbsXXOdpHJzYc+NxwIaxkncHrlz01ty
         Pl9jJkYR85Au6atFjKEb0v8rPcCNG1sp4ZXQT5QKKjtpzw7otWV8pTQJhWS+GYXWw4Zp
         Y45pfRQuKZCnnmGQxUNzntZo4pflkQi8teSnDDYYL0N4CiDt6rZUe5VwTZI5TB467983
         aWCLx0iESMbMOOL8L/RYE2zApBQDjclIzn/VSgJpX8/pgj4cWlLbyoH4qXwC6BYsJb9A
         NDyLEW8FcYLSGeDbc6ylpANwjdtxItQvhVUemnXeQ1GLOXD5BVxjXE/yVcCsSQaX5FXM
         t3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240348; x=1797845148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        b=lpGB+39zgq5/XP+5RyJIkRwpUduVdvnWCZZ6JR2mj1GI4toNX0625d/mpn59xCYUmG
         k3jodYyugFxoFA0vk9tWkTiEqi2uYRm5r14laqOO1KokU5b145i0zTju+GHiIILrkUWk
         vG7Hlvb7yK74aQnf4urfPPGna/Cga6YcMsOqfILbZvAmwbkLDVMXxtvNqPEuVJOSF46x
         n5AZ7Kuzw/K8kj+1NnlM+JClfnbxF3Fd96yfdnhR8jn6Q0WOGLRZXwZrK55YtjewcozZ
         nuveSxIVHdCw52RKHGElW0Gkp7ussbPb0ci6XRyAyujAC+hbjBXSiDIshxGQgs6ky00p
         V4iA==
X-Forwarded-Encrypted: i=1; AL+hErG23/6P1G26dTlBBqEih1Hlsi8DsUWkfatheurKerMN28pCBN4zAcYQbfAV6j2wfOwfXICqEvsqs+q/jI4g@vger.kernel.org
X-Gm-Message-State: APuU4Z/9QhonGPQQuewKlONaSefJEyaHePtp2NfqZLZ7IMBsAzMvmqT1
	dugX1x3XIIAMW9wLgc3oq3Cig0YM8M2igS1miDPF06/jrVRoFSWlUIcA7vQsHpjCZxRrwtDaX0R
	ma2HREUPfFITh2rX9sb/dGT0Hb0J9ZVeyb5gx5GucrQWttwT5aB3f5nVEQgUyBUx2i+L5Un3kix
	mQax7eFL+Cp3vICqrfUCDDLsfvkSWUHB5Vuq7AS0AL12w=
X-Gm-Gg: AZFdTZdJKjREMtxah1uuz+DoBlVJ13Y+oK7tEGVEjSTzTqnJ/g3Iumo8tJdROFFkSMU
	+kJC/Y+jgbVfOQHf4DEcDRBoRhuqzAvr2SIa/a84CBpJ4yTNBk/PXzgVB9P9pKh+iQEyH5TQSYm
	tCE7OmiMlJy5R4hMLuxC2eyZQrawuPR4C6Yudjeon6rtxSeJxdAnB2kh7+HdjpJlXWpewe2Tmh0
	9J5PcSlVv4F4zJMqZH7+EqMBbgjgFTrRAP6HY9YiFnetkXcQOq3dn5KAn8sy0Dd2mCKqQJPZCND
	KK/EAfvQtWM/PBHGjwXI6Z4KFk7hU/IvgKZl2uk=
X-Received: by 2002:a05:620a:25cf:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94af85e8966mr1293367885a.24.1797240347950;
        Mon, 14 Dec 2026 01:25:47 -0800 (PST)
X-Received: by 2002:a05:620a:25cf:b0:93c:d209:4ea1 with SMTP id
 af79cd13be357-94af85e8966mr1293365185a.24.1797240347565; Mon, 14 Dec 2026
 01:25:47 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org> <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
In-Reply-To: <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:25:34 +0100
X-Gm-Features: Aa3M54p_5oemJc7LuCpMMvBYHkhUDTGPlmdVgXrhn7APxKQP6AqaejzRKzMt7zw
Message-ID: <CAFEp6-0HK3VXQp2BFNQsYXyJKyRf5Rbjz6k4Oe5+VLr2+X4now@mail.gmail.com>
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: bod@kernel.org, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fb61d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=HtVphOfzkCW6XcmvQmYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX9z8yDXZ2Pc4f
 h9DkJV1Qx36xnUCKeerhlVVR9iIcRCLkrDAMVrv2DsC6PO+6iB6ccpzrFr5XVvZS6OOuXmU2KZw
 q38l4BuxX+N3BVZeGys8ICrp/RvmA0mBb7AK1kTlAjIzScGT0a4O/rIMHsYEDZJCWp9ooY+dyCG
 yi/SiC7JBYJszWNiGJwqLTkoJA0tSeywYuB9y2IxkVVZb4NRKybq+OHwkhti8c2LiJCSrujwDYd
 bZGlBBhVrFfeFxFXKHdK47xZEDleUT2uFfi8/bja8oH02NWC90EWmsUusJakknAeMt8TKicsqFC
 9U0otrhRkzhcgM04wwRz16016J2vTB4rdZAfEC3z+VGyjutxk4BEUO1GsqXDIFi1JjM7fqlTCyp
 4M0ENQBwm+2UUDcbEHfSr+Kd6KJuNBQ4fyqsz1HJTReZqQDEftd43dIBKCJ40AzMB38d/8mkzlv
 3y4PQPFLabu1VWnv/bw==
X-Proofpoint-GUID: 8ZNDX23wvkVA_EHii_6MWoEO01uwCJrP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfXwRMOhgrs44Xt
 m1LfZBR7Vn3mrC7NLBAVx/M1h8zxoJnrGM5YywaBfyDrD8IaGkEfHzDhjaBtW4NQcm9ynMPn6b7
 cxVFqYYKbXo6yNiguTbOZ4EXD0Z1Uw0=
X-Proofpoint-ORIG-GUID: 8ZNDX23wvkVA_EHii_6MWoEO01uwCJrP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

Hi Konrad,

On Mon, Dec 14, 2026 at 10:03=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/13/26 6:11 PM, bod@kernel.org wrote:
> > From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >
> > A previous commit moved all of CAMSS buffers to use contiguous buffers.
> > This was done because on systems without IOMMU we need to guarantee tha=
t
> > addresses supplied to the upstream writing bus-master are physically
> > contiguous.
>
> https://lore.kernel.org/linux-arm-msm/2c31e18b-18a6-48f5-b892-b343f47907a=
7@oss.qualcomm.com/
>
> I would still like to get an answer here.. it smells fishy that we
> would have ever needed the cont buffer support in the first place

Because the CAMSS write engine is programmed with a single base address,
so each buffer must be one contiguous DMA range, with or without an
IOMMU. The hardware has no scatter-gather support builtin.

vb2_dma_contig_memops is normally exactly what we need, it guarantees
one contiguous DMA range and leaves the physical layout to the DMA/IOMMU
layer (physically contiguous without an IOMMU, IOVA-contiguous with one).
vb2 allocator sits above that layer, so the driver should just state its
requirement, a contiguous DMA range, and not care how it is met.

Regards,
Loic
