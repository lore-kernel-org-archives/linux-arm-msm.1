Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255260;
	b=LaNtdPQ4iJZUNhJEO7wSSmyZ33qbVOV2iLMrXsTMgUW2K/HoG9D8eh2LckMm8OCnieEA
	 ZA74hGBcZGnjXZVVXPCcbEmMdk3A/sYMw+UrBKSd7dNyVP4/oJq/z6LoHPu+9pQdMmzbK
	 A73skjVmTCJ4Z8OBUVRYf8C8MNRAHhDVLBw97bnXuKwcZzP/jhSAttqsXExOVnPjRfGhX
	 OePT4uCFYjN+sT1L/FPYg/bH/UHjTNHQANH61l+UFDwZnfcTGp0oeZxgRmWOciEgaFo2s
	 qxFvpZFGXq02+43L3a8I5nI9Mzjf9JqRVHXRiK8nan6R0TwQ6MVF36Ry+lPTv7prktg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
	b=mlTCu1kq4ufI1XvLFTUMEHAdFIroNtKwkhYQmsMnNYtO05mTQPmk90GI5LI7h85oov0L
	 C9YXGIZ9Rm1pc8xQ3d1fj+7n4xTgonhhYi8q6/tp0Us3bsnPYJpcFbp4jsEOPuXWQiLC7
	 RXv9ByUavSYwBXYvy70kKnruOUi6qekpfgy02//dzRgZNyBn6CwQQj7xCR0BT/OJrLAeK
	 Qvo7UthHu/SCBBGtL794T0KEEWZFK/G+Y8eSrD2Fepv8c9o4czMLcTyCSrMccaLcEWXHa
	 Fa6MigkieSt4kiugDw8vTC8ip8kpEGt8AohBatGo+VuOLaUB5+PDxWjcJeqxiDrs0uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WLntJ5/u";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNHbWbzX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1ABA606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1ABA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WLntJ5/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNHbWbzX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHE9K1586987
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=; b=WLntJ5/ux8sGSWSy
	aS/3nA/dAh5CzMC+SBdYc5/XW1yCHDhyTWaQtNYpT2hC83nuB4ivHKBgCQk53fuR
	/LrkcWzbF/DVaolO38ELZLyQsPmSX8PsraddouLi9gUkXPLrC1yLBukvOzlF4kmp
	POdFd8Hnc7yidf5pIXYS8qL04UdQ0njMsmY+By2w62TvgO+QqWhjHBAp1NwQbNmo
	Fq3lCXE5bJkYIYiEz87q4ZHV7L/u9dFCA1matfDALknS6QGNZQlCBL6WsvgZ9fS6
	SY7pCKla0Yn9yZXTJwDnri6wPn6veRXe3qGA2T8jjbTd7aegtFLy2BehHPLGq56+
	jB27Pg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988r70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:34:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495dd0f07eso777535885a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255252; cv=none;
        d=google.com; s=arc-20260327;
        b=bFB8Ka1VCSvXcP26jQqxusBNl5urNe461Saq3rMhwyOQRkddYjIbKJu7JMXuCGQDhu
         DVcolxY+xi0LXMnlaGFNlYNhZ7x4+wEKRUp81L4R8pxZRUuBimxt79KYYXhYrgrgOD5Q
         QH7OQ7fKsIjAJ1bs6KXSfzp4Gu7EoLNin5UAa3RnlmAoCu2CBLYmQ0uM8Kl0OjllyLAw
         RKl6y61Izpmkta4UwwX8AkoFyixwRkB7EivFJlW8ftIhnHAeKi/pzDpNcaZlqWZVMpdG
         3XcGAdngD6+PptV77/gI/1YaBxANXehj5n8bLtVY31FPdEn3BEXcHuKsO92iz0E/6r2N
         SvCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        fh=Lbc7OKVDZL4pN4V/1aNZRZbUbIKgJxcvpNV9nq7XQPA=;
        b=YvY26dfclFqVKXNKYZCg4k+EsMrBb1EeKhYXu11ypO0QgJHjEdA5iXXDcYQGo1P/mM
         Ie4yiJyAl2NO1i/EPVK0lpNvHkojbeXBM/VeQhmYV2z0NtidvGIQ0I4H1jOt5nshSJRl
         PykraB0Ui3kQsdStFnss4mQ0g0jJAMOVV4vJr5c/LqZMW2aOE9sFVl5Ik8fJSkZE1oVe
         UxeYZ1eHYkjq3eEENyzFeCeH/HR2Cxs2eL3E/EvtKQhqnEUIE6lJ2mPEQEriYiw3fYHC
         1nHs2VeyUdpyrzZn5Ql5VGYlenAnVysyu3kUegxjxyhyQxg9EWlRE5jnlNaxdsl+9iet
         1AbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255252; x=1797860052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        b=TNHbWbzX2Hpcs+EGSOB5lq9iDwcbqmjMCPnc8TjTiJaQfvjTDogg2Ev5A+q3i+LJhJ
         YqrSk/lPiJJ1z9qlAV4uiAJPj2sVIm0ak3qNvwT2xOEEO8NXXNDyPhw3Z2nLXnqGnbQZ
         mGrH71clIjmfeIVXQjBz5p8iuUkWUT2cY206lVSIHIlL3QfByd6jhnrGxeULoRzpBIkW
         pin2aMSXE2WKL9wJv1WHMjOYKEWTwF8OZ5zyuph/47NshNVM/yLYy3PpRzxmut684NWd
         KNIo7uvUZ1AQt8hbQXErespv2cRdPwvb9YlfyL73E51bnuSF2FBRHUp8qpAq9PCfLgtb
         TI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255252; x=1797860052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        b=aJx5LvlAjHwnXnz/fep/i4WrD1s5ESVXiqqUYBz97PfUPo0viyRnYval+8mrg7fUqF
         SImJSTkXNz00l2nTRsB1RVa8qrS20ForgChn/Gjsq2jy4ow4P8ij6ZBGADSc3dmx0dzm
         +SBobVMz1aS2pB5iuDqNvqHghRAPVL4iQdJ+JYfHzlv0i3etFLDbD4phxvAhG51bV+uc
         Nu3NpwUBzQ3mPHDiWTC0My2XY/H9TrY44cWD0nDr7OkC5lDPtxMCdifBhmuyAY9LFpVA
         2JuhOoi3ra0Hu9qrOSx0Em4YDCLMbOob/c/XaQnyuj7HsuEaHl/jRCQb73iCtlJ/A8Px
         xY9w==
X-Forwarded-Encrypted: i=1; AL+hErGJBqWX/VG9w4EY1Q2LssvHR+iKHIVhUikXZPS6MAGsraiSv2QlITpOEoJSaJJzuoTj097zSCzF39LLfbmY@vger.kernel.org
X-Gm-Message-State: APuU4Z8os+Sv6sRmVnn4/ZPAFD9RhVRfGiP6OaTmvM9VkmyjiTICzAo3
	w3vd9P6B5gx228LS+oFIgBkHg8v3W7LOPRzMjZRs/+n6sZugsaV5xdroGbavP4ds8yvY4WQZEVD
	aVWoozo/ooQ7Tn2K/HVjlgAStA4rVbQomDg3pLxUrlUzOjNXBeO2U9z3OQ6YAP1hzJeKELGbw28
	MUHG81mZIgDtU0Obwd5ykLsQVw4/YWkqWwzXVc0AAUmW8=
X-Gm-Gg: AZFdTZdmcD1zKVNyQZNARojS0cugfGiuVjR8MU36ijWAre2DXJ15q/LCxmtXSr+GXty
	imL1Z+PPmEU+go30Tpom6EEZZVsV0O+hzhS78P+24e5Np5mkKZMStcI8SnAyhCv+pjAqhv5lTrV
	p1CebQEbGuvmrqa8mUwoy2UtsPP8opgGIa9pQspdV4D2+9OsW3phepEPufxMZwIM7CqFlileFkO
	+YIMfruecCOBqFW2JIPMmEKNdN2jdMf46+mWZzN2iUUzmyf8UpG+qM6K+kvxzfrX3C6FBGICADA
	FhgeUb2PR35vpyyBttzCSXgCYoEKfKa9rz22VDU=
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94b3ed72709mr804922485a.51.1797255252374;
        Mon, 14 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94b3ed72709mr804917585a.51.1797255251895; Mon, 14 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com> <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
In-Reply-To: <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:34:00 +0100
X-Gm-Features: Aa3M54ok07u6XrXxNkYvTSSUc5FWS_-Y3_BosVW0YNU0IcYbiVmBpqxZPNfzYyw
Message-ID: <CAFEp6-0dYU+oMYhzxE3_cXfw9jH50jXi6TqwMF6GnX6jXVSEEw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Luca Weiss <luca.weiss@fairphone.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        David Heidelberg <david@ixit.cz>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ff055 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=40pjNWuwAAAA:8 a=NEAV23lmAAAA:8
 a=YAyIRdgMAAAA:8 a=6H0WHjuAAAAA:8 a=mk_zdDD1Y3Vk6S99NqsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=coQwfJANHVg1YNGTr4By:22 a=o1rO4XtwZBNj6n05oSJ_:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: sffDoVsEGF1wR1Eqv6nIkrxC4-WAGCZO
X-Proofpoint-ORIG-GUID: sffDoVsEGF1wR1Eqv6nIkrxC4-WAGCZO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX56d+wStyFXOi
 5KWOYawvLkRmR5DemAMz0Sgx3Qc69Z4hHS0sjGizcz1MDemQMQVNm4cd4v9RYbFkOAflhf3kx92
 02Sg+SBnmOyLBYe1W2AidnJpZzz5tqxEV7u5oZxB89S/50A3aPPh0NdEgql5qEKCj/s9WhCy9Bz
 mdfhImoODCA6sOqoRsPAVAKcqNRDK74Sos/nbM1excvUZtv19Kuj7ZG/+5eqkeUYxXduT81JetR
 Qfo2VbiUqftIMbAWqFXTyC7gHG2RRDa0WLrP/iSmgcIWnzc1vJeexaDum8oI8F2Sfv9sqmwd8UP
 CVoTRSYSJfWN10amO/GMb7R3rm3paMgRAi15oK6xxd+mhqn9FUDBEJ8iJORs+0NE+5s1N8QxOFS
 BNfOjpKDq74EggHJFCwGII+eIz69t7qn74oLqfmtNYG2Xwj1RnKSH26eBmfGPEUvR40Bccy/koF
 2AreOA2WCZIVkGJz0vw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX8SwVShcl/mZF
 ktc1ih6C8TiB+GjFVaLLRUu/NxFgeOGK0wIbqNhjarJWHy/zvuVksSy9BHffKWBYPPjM37pYpDm
 k+MnImDjCZrcY+6aQ91A5IzAppDfkFs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

Hi Luca, David, Allan, Bryan.

On Mon, Dec 14, 2026 at 10:59=E2=80=AFAM Luca Weiss <luca.weiss@fairphone.c=
om> wrote:

> Funnily enough, most of this commit is what I've had for msm8974 in 2022
>
> https://lore.kernel.org/linux-arm-msm/20220522162802.208275-15-luca@z3ntu=
.xyz/
>
> To quote myself from then why this change:
> > Taking a photo without this works but is offset and doing weird stuff.

Thanks, that's interesting, this is kind of expected as we don't
support non-contig/segmented buffers. So I guess the write engine was
writing some lines at the wrong location/offset.
This is also why I'm not super comfortable with reverting back to the
old behavior.

If anyone wants to try this kernel change (allow_cache_hints):
https://github.com/loicpoulain/linux/commit/19228c3d9c57a21928b7073a1957fc4=
a34df9ece

Along non-coherent series support for libcamera/softisp:
https://lists.libcamera.org/pipermail/libcamera-devel/2026-December/064440.=
html

That would be super helpful, it should fix the performance issue
(non-cached buffer) we have with contig buffers.

Regards,
Loic
