Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915413;
	b=P8CKE/tKW6gF8E9tC+TdY6FL2nwYNmsVFh1htZk/cKrrthpQvAvujIvrjZwipGnWX51z
	 gnhLSBEqgyKOCIeOUhLk8yxWA4asDXFGy7YTeru3fqdXrY0qF/uIFyu8qMf7KIeFrh1Cz
	 uUXJwY41IWVflhlExVzUOjyd8yhDMVz2HabeSHW60+SIWUt2HWnZFyXD0/CDktJmNa9Gq
	 ygMw6yMfHjMpLpPwaWpICk8LYrRkbpZZVOqs/B4wgPZ21FsBVGgzoG5uao0po+Aje9Iq3
	 vxzDHJzu1fZrXD5fM+Hh8yLkCtQArAmyYRykmYH/QuxqSrApx6qLQuuzU63Bg8d4yZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
	b=h8n28qKNbv1zOYKeOPOIhEe+KeNlV7SNVY4fwCWzXx7+gzu27wndSi2EL+0uZSWiYNg8
	 8NprM0tZnkyXhMWxlU4EbJwazP2CvLXRAYy8B2WKEJaUmLTsm4QKG63YoNsHZsRJaqA8/
	 QPoZHKYLrhWMbtdbNkuGYv7KzkjZ9O71kT4DyJtxi9JUvmJcZjU5KieHf4ky57FGr3Fmf
	 HsAGtkYBd/qDMcfR4Rc88CW4cEUS66LQmhkmBo1XgiMQYALReS9w2toSI0ezTvVQZCrJW
	 zEMf55dqBGkBnhRCdJp8cf73gvcTthrQVVjIIu1e4WHOLB+XORou2vIYvJvSyE3eTAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAvlE9uT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkOSp0HR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCB2606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CCB2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAvlE9uT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jkOSp0HR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADF8SV3749884
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=; b=oAvlE9uTELpjM9gh
	tig28jHrhYuQ8wxNTJf8XK5DcZa/H6QkOtsXsbOsXay3ShzfAAvfmuaxzDB+nZE7
	MTQ6FWHy5gy2GHBlfv1+ZAZ2w/am9GR1ou6YHQbHXubI7SLfQv8grjFWfnY9s0XO
	TZfagHwUhssfHDtwpnP6ml/tbHUfMGyHFY99PgUVNrU0guS+IdPuouIqsHEtBkhS
	PGFlEnBL0N7HGiOWEULokeTYd8XVEYOwoBuSCWXA4G7UOO1CUc7duvfgzOY7XChh
	c8CQH58NS6TwfoB2OJVsAh/zzHtdTzndP+mApQqhzI/SxHQmxl1revylqLuwbA0z
	hI9arA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphrrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:10:11 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921246186bfso14400806d6.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796915411; cv=none;
        d=google.com; s=arc-20260327;
        b=Tj90GEShPYnMjEuqZtWczsmd8v7e4QlcP5QNvZ0tcYbG+S+3oC5AtU3ZdWdZJ26DBZ
         vG7ggzMC49+SyXmNPcVT1Ygo0vmbX2OLjFszCubAqjjzAvoXVEZAcG4m/tJbKhJfbbl3
         +fE87kQPmys3hJ+rs2vwukqe7c2y5rHmtAJte0TVx1pz2sYVi49tXe/iWviJ/CsYdUO5
         eDJjGuHrUAjcSg9qkwUMkbK4a3PFIOJcc+XYGzR9GPffybD5hVii5NEVtgiB9CWZPVab
         9Du8kevJD4kwJ+W10iUEF60/kWMoKp1glVYz4/teBFMWe5FeUBmSHzs2crHtfyZizFDS
         6b7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
        fh=oqXagUSuEOLhiKdeluNZlWq8S1rD/69BU/hyxJ1u20Y=;
        b=OnJ+wF8Q0abZxnNJaS0TWSZoegdNSwSF/iDBIInRJTYWrH0CrXQRNBAHRHYBfzZxea
         p2K39VnWfmauj/Cww/5uCO62HHuAdvRkd8lt0GgK9nKdO5kg7kp8JJwDW9vYz4PvObLh
         9bqRmDMoP4MoJa8gNLQpZPwe3E4vUAYAQ2rAQTNB+5fEUZP5DMor2psPutmO4O7+BYEW
         8Pkz+cSggUHyZpX4XfN4dT+k5kg3EGyL3THow3gGaS+rrD8gDZl1ObnV5la7mnlb/UVz
         7myuw321xZWQEADl6drbcOeV1/V377gKDN47wmnbNz/KvWrMyunlMuVRfAG1m8JwCtV5
         3YGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915411; x=1797520211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
        b=jkOSp0HRoyfujMR0tzxJNFlLLj/FKWavPNW+fU+20XPZLcR4DGgvrEP6m7+CAwPM0b
         SY9QryWcZjhPD67vmTCSGyoSOULLVeH5Gu0xs4k7Z0fOOMO1X0oiyksvbiJYzrvvYI+W
         4955DnIXwxKUaHV88g1hLSz56sIwtG3cxLQbGDISlP+DmT6Y9wnZ2dsedyaTUYaghy1i
         8UhRQP6upNyp6gX3HaaFVEhFsLMOyy86S3OoASAKZEqQy2xvXxFsKdmHIe5z2/27DJ/Q
         GgqhwI/Xv/PK0QCf2V4fH8fKPYMUC0vNnj6lPSdYvR5eobOmkglc3NScS650mN7+fKUf
         1JXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915411; x=1797520211;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TJ67ZKtymNVfoLXvZFd2UV4dDeQqQ0qpzgRy37ciPVw=;
        b=lVKmkbU1/39hS7wLbwSp2Go2FHa8a+l/jyzVAElcN/ixEHmKcuOK8+h0x//cE1EVWa
         vXvfquZXxusOrsnQNqy29c3AfXtizamXrQ7qc5h8dfRYnIvxrsLs5cf2BHb1cs7QOdta
         IN4Nl44R5wkpNgWrPKXYGYrZhts1nFf8AsjaQQq+LMgdN2gglevDhjRsKKTWFHllHv6K
         5dUIhZ7XwNFEfS2U1siuYDcZmBqLrpIaAXX7VuimVMfD9oE3YWCWzExu0oWVezzJnT3Q
         VM/zP86F61n839C1fyLjyJgLQUDpUkftWDy8F6zC5t/iNOCxa79ZUipIQzq2mt5RkEpB
         u7Qg==
X-Forwarded-Encrypted: i=1; AL+hErHxCZzXmxiSf3sk2dxPiiitvgY5acdQZN66t7h9HCX7IFYL8wlnvF6MmoRXCOGmGDsykAfCBBPrcyJMncYM@vger.kernel.org
X-Gm-Message-State: AB4q+uH7+VsRQmGoC8wPFrTkh+nXGwyJR5psCmRooWUhKnW+irxq+8KO
	FUkBy8gej8lPGDJiaQQm0Vz7QUMjv5OJfx8tXrwQMeaDZAgEgbe6VrqyeCuq30OT2oaAspWdHlq
	z3T+tRCowwo9o3TmzFCiEMd73QPVsVIVuhJKhaJkAM2HZWq/4Ou8he2ZpAPj0b9ah4wKHzLQqbW
	b0K4A9UedkTNrWOrZ8ronGQhc0MBeMmW8MyYqlClIaq4Gi3xsdk61M2EdTqdQ=
X-Gm-Gg: AZFdTZfdXwD4JgxMyJlMfGnT7XWT/S1MkoSLcorPY92SPkua8haaWNRA+2Keo3PbHqJ
	IXHg9PvmAt+UmpOXpPAFYZYL2A39ONyYx7C2iqStHjF9r2oQW+h809eagll9cr3VQ/eBNUVhHFB
	ffXgI1fLfv+SHyIdE6gIKarJyYcfyIlWUzvYS/SABHMxtm6s4aLz8XxT4xrg==
X-Received: by 2002:a05:6214:519c:b0:921:de91:baa4 with SMTP id 6a1803df08f44-923c36f51b5mr92610206d6.32.1796915410584;
        Thu, 10 Dec 2026 07:10:10 -0800 (PST)
X-Received: by 2002:a05:6214:519c:b0:921:de91:baa4 with SMTP id
 6a1803df08f44-923c36f51b5mr92609426d6.32.1796915409964; Thu, 10 Dec 2026
 07:10:09 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208120045.GA5393@altlinux.org>
In-Reply-To: <20261208120045.GA5393@altlinux.org>
From: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:09:59 +0000
X-Gm-Features: Aa3M54rUj1r-NqTqgAC1ToG7K-Re1ymx0HAHdjs_Jtj2LrkE7GfdN4rhABaRDgQ
Message-ID: <CANyhwx1bvcdxLaSSSOko8C8BD-Ou4duEK6GWKBWrabxcU3+V2A@mail.gmail.com>
Subject: Re: [PATCH] accel/qaic: check user_msg before dereferencing
To: "Alexey V. Vissarionov" <gremlin@altlinux.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
        Oded Gabbay <ogabbay@kernel.org>, Lizhi Hou <lizhi.hou@amd.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        lvc-project@linuxtesting.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX3l+P/eFjtaQ8
 4rXebQn/MLC102C9epOorzNwsy6YsNRUhOV8FKiEpyDgkhblinBAda6QuMBXZQChEU1ACLHCCGR
 koyliRzLEJ7qCKGbwOu5FEWRbUHIASoie61SnD8iyhDCg7iEzutSjO/mfOxuAsIeoTSc1hBu8Ug
 1Op345BHTa3KXP/EpspBnROPpO773drGVACIygO66ujGrACiJWDlL79jXwgrJHBp5c04RWXGeBL
 xL7Vo0o3HN5+CwXlivxQ0IrA8Ma0knvcMPzETZvCpklP95OH1TdCygI11CbDjFPQ0kBK9GfL6Kw
 Bg9SwgCdp1pbMV3gnU/hUSoVxizN00jB2Y9WibROQBm73K/h032Jp178+0/5PJ2DfvswhDMOOcT
 uAYfc6CdbJYnL/1MyO/6heOZVGx0O3JE3qrvr7wDt3PlCM7PACeoRdKRm2X1Ht59KFv/0qOgkgn
 enfcKlWUNnzwwWr2OEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX0JE7Uh471r8X
 RfHqzdFdWUlyiL2gV8SfFOp+dKfkTlVqD2AK4VOqzulfhtSkB2GLr2cRKhugiMl1oHOym7ts3R/
 DrYMbh3Ry12btOu188qu1C596YcGIK0=
X-Proofpoint-ORIG-GUID: 8A1SBj-66t4kGBCoVx4eL59XKJd7bHdD
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac0d3 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=bH78PYQqAAAA:8 a=yUOWWSftkAYEP_52jpQA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=TrXR8j8ql9YpJ1_1srv2:22
X-Proofpoint-GUID: 8A1SBj-66t4kGBCoVx4eL59XKJd7bHdD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

On Tue, Dec 8, 2026 at 12:00=E2=80=AFPM Alexey V. Vissarionov
<gremlin@altlinux.org> wrote:
>
> user_msg is dereferenced at least in decode_status() later
>
> Fixes: ab243f74ab40 ("accel/qaic: Address potential out-of-bounds read in=
 resp_worker()")
NAK. As Sashiko pointed out, this will cause a regression in the orphaned
deactivate path. user_msg is NULL only when orphaned_deactivate is set,
so decode_status() will not receive a NULL user_msg
