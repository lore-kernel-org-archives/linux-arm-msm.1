Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798211770;
	b=cpN+ZYEOIeO4FJW+IwX6NaSY8wdnEhhXO3Hp9raeWhwmBa3tuFAyFKOvc8P8V1mhwLnW
	 UwwUakNPLhi46EJwIVaZ2hiOpA6hmbno/unP8kKa/jtK8x8QyqQenuDZ3PpN/fP96JYnW
	 OTIsg2FtKDoI551Cs0xcIp7wOxf5SnGB8GIJXHBtkjyvFKvEEc3aNgFOU6m/KYhQI19zJ
	 4cEnty7ALYdHWEFzDEQLCyidQ9Jr7D0zQ+wB92aInLbAhyz9TBLbLeZQg8jX8Ya1IA+z+
	 IPqkSXHf0XtBeL3HTiI6P8aUrIy4+G1Y20NzhBCNh5P/xc/Jd0ZV6W+U8LrmmlMgWUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
	b=kEnfqxTwQSPyQLtNGhT96bQzsww2mjsNSUc0lCvX0LhuGAjltYhKTrKleM7CSSqW8UaG
	 tmoA1C/wQuHZds7f/xinrQKBd4qFiALBlG9ERTLkVb8/cgZZ5DOUjYwCB08gvoObgdsbe
	 LdRMOerbH7kqixAba63KhPusRci42Dx1z5mF27llTXeM/ott3AKGCYd+lCQoDHTI9Dit8
	 1nKgMeZWVyDA/FbzEyxgoapNpLVLWGYDiBCYfXhDwMFsyUdEmBhHxcOzjbY+3WuS5eJ3E
	 0oWRwGkDrC43WTNiB/ZDkS+3bYxIQUTdKwLLYAdYSuRYH/294uf3+BSrSMky2OvOBNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626E9606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S6xf6nYm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OshEkK4O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCC1pw3425613
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=; b=S6xf6nYmpCrS8+dg
	QLE4yGt5S6cb34Cv+//VxHUpEnM+cZwfxN1gD4Qc/WaWDyoF48xu/LfuD1dUXKjI
	WsxNQBL9MoRnQCoPkG0Dg8P+DthJsCoU4D1zHJTf5pCfgmO/ZH3H19m22fptqcJU
	wsenNQr6qbFl3grN8R82ExieYrsOx+rLwxVFJWNFI4x/uA3RXYJqIMyThh7UvsSh
	wC5wZd91mwsqMV0iJNesd7now06um871xyYRGm4nATFPE7VQ5Eyk8ELFWyx9ldoX
	ZHI1RoFE3UEIMF4cmFx/ug32Xf6yXhvsJmSjhXyz2IwxmvrkwlJpsXV0L2qElpI2
	gsldkw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46ryqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 15:16:08 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c68ac7feddso9332225c88.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:16:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798211768; cv=none;
        d=google.com; s=arc-20260327;
        b=JoBXgyPou/DmR260R6ZViQAAgpXyoJTs+0L7ah3i7/HsyY4sW2/52pgPN731GD9+Zf
         ipLgOUyDk4h6kSrurBs6aU8vgrGcXdhOySyDjA2/k81AEOJAsojNmKitiDyFQIZ1HSPA
         0WV3Y9KXWkIDHU+l7IxgjrZMDRVN51jzzFEqrNDCic9HceJeWuVV3/W7+UGZ/E9lMBX+
         CuizkMsI/P5HdIxdzjnqFjsUngieam21Hqdqa0VJQ4/j+pNtkzcxB2CMcvK636XnDkYc
         VwXb2j23dbBXXqQJ36F0NR4jQ/SGYsV+O5RJjuujmhQuICLNzNnV5wJehO9bco4LyDb/
         Krxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        fh=uXOPcu36hEWBqof9TIk3kdtnA5tWpXRv7wIUSUif4KU=;
        b=anBY1OlXaDIJfctlvqjtoWYJglXI1wB5dgvY0LSGS6sItVq9fLPATx/g3zDtJkI9kh
         e4xGJoTvNZLU06bieICnWYNNaKL2J+f4nX11YckfCusKymqjgJGzLkOSwmSWkRRq+Zyx
         CHZaq0LMGWsz9pVq5TtZWQig/j+uUnFyUbkcsInAT2Mq97JKOB5pvyO7q4PcL3N7IdFI
         LY41TkfBcexijQwBkrQIoSBOmJrYs86Bj4wb+oJ/jAmLRpuTQXu65orONqJw5rxXrxNd
         Pjp07duDQI8cexSL1HvIcL9i5ELDDU0fsWIGT9GeamUbt2r/FyLt5XZMuXxF5fyHRvrh
         Bp3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798211768; x=1798816568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=OshEkK4OwD+OKRdIpeiPBCaO60fUcVpvYXC1W3yNcaIMlTIQGBenGGBNOgHPZH/XPp
         Z403hk+57kPsXV9wc392/ndk8Qu9dLsDDBKbQOBuKuFtP/tekxr8vuhY396K4ZREqECn
         RESKmH7zlP32PN2iK/ICfevpwITUO3iTTxc+nfUXedZq1gLe5kiVJb/4vuV7pYLDy4bL
         JcUIHrfFA5Ci85pqqP6ziNHDJc/JGPUVN9+g0ogsLlI32TNF1u8eM5oi2sVMXjvLMOTt
         GBOn8X4mDrP9C+cj749As5c1MrHMD5BJCSZeQCFDZ2X8PNMV5jvFcs5bMDFKmbwbO6TU
         bZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798211768; x=1798816568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJgQVqaEDnXA5/kkFVEIzCIJrI4PdzXyuGWTR4Ll4Eo=;
        b=YEf6dZZXkI/z673Xglg/rn5ZGDVaNnTFd9kuebHxGEIGEr2Uhp3XU86l0gDYbLG5Kg
         8ZbVwdqm3AM/Kh57wmMUMXxbAiMavtqaE3gKnV4mUtpE5+Tz08BY6UOpuHSGStf8OH2m
         zCEkBwLk22+Ex/d24O0+ZhDLoVXBGpwoOhjLZZZRKUdPmG0VW8ruTFmsXZbwQGdQOkFa
         UsgFSpZCYueQQXMTLlX37bgBqbTKTp0jEXVm5GyQ9KpQKEy6ak83ansBStf1iWZTl0Y6
         5aODDC7dyLfEsozj0gl54sV8DOJzi3Haw9Nxcamkiqn/ZlmNCTIoC9oplybqp+MhPb2z
         Xd0g==
X-Forwarded-Encrypted: i=1; AL+hErG+bIKDnbw69Ts71n5p+aUNDwt5LKZ1Z1t9SMSZY/CzchPRdEWOpxvkpw959wrzpW2Gtnw8HrMq410AhYpI@vger.kernel.org
X-Gm-Message-State: AB4q+uE0zozkUsEqKIiFIuh7jI2upuKn6NH2AaMtvG1DrpDfHHlp9rmE
	OyrJbGpvGRp2Ef2QSk62+xT6ZfM7STdB6sIJJS5UFVejzXgjxPuqbbUYUND9nOl/k+z8F8D9SXn
	0ThZ524VCLU4q6eG/EiIZLiZ/h7VIShVzItR7weJA1rVZaXSqx1E8WI7DnRKGgRE2cerr+uPd7k
	pSUC8069WlppBfe6TLtwCu8DhNk9RtcwlBnoHOg4FVq+Q=
X-Gm-Gg: AZFdTZeRJFz1ekgqcnNz1hF45m7kv4vTgfL65n93B48I/9MFI16XBplJHKtpzcS90Z/
	CHqnE+YjpW861d9mtaTZiW8Ir73sorPinXeiKkC4Okt5hyGmxPV77SIS4Ewu/lid2u0CPIdOAkI
	1osylrd1CBcoW5r7U7rf+aRDKrHKIj3y9z93I4pI/M55R6/g1igED8foRGK9O5jdqorA==
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr18406238eec.9.1798211767816;
        Fri, 25 Dec 2026 07:16:07 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-38b182068a6mr18406204eec.9.1798211767269; Fri, 25 Dec 2026
 07:16:07 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-2-e46f548b0d61@oss.qualcomm.com> <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
In-Reply-To: <20261225-white-tarsier-of-pluck-ee6bb0@quoll>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 23:15:56 +0800
X-Gm-Features: Aa3M54oLacqnuHVCfcYblGbys9f1caGWui-zbxG2UMqjGo0iM0c9yuH7nWfQ3P4
Message-ID: <CABEgwVO6TZPUmcs3z=qQjWn8rjjfkMvy0QHFf+9ox+G2mya=-Q@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] Bluetooth: qca: add QCA6595 support
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfXyNowCcePvW7I
 65X1UeJklb7GhZU1HGcc0XWof85MuVipahpU7nhA9q7BPp8kToGMTsr6ERmNhPSSVLFYDEogOlr
 dwg4osNXDwSCBsBdHqUUbbTuLUPQ98w=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e88b8 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=8Z8VypbD5iNTPSuifuYA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: _IA4SlxffDx0FiKXBnQ-Y3JWHVPei599
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MCBTYWx0ZWRfX6R+qiVkLupeo
 VSjIYXyYlnLHfrTqktdBfwnuueFzQ1crhJZdZLRPndu1gxyaTI2460VDjqWC56NyJ1C1GIPDCq/
 Ed4JYzATwP3Vv/Z/zhWox6H0yGms4xgn7AtKUNGAgbBnDgAMkv6rVbsKaMpdZcpVN/K0Z5lu1f1
 0Seq4JEwQ6wvc4oqyWnTKJ7GN0rVFtq1m6D1he2amu0dOIMZm9bT01+Obv6IsWDOY1GiblcQhuc
 M/qPWrxfYk32Tob42sLpmn7oySBZqTnvIusyVq3KsouKgogvIdKid46wpw3A9xYxKGWm/7npPkf
 PDm85rJobU0EQqAn8+Nul7F68njpw+wBjPbV4RjRhmvq3uuobAW5UtgdZyRBTBReYXb2G9TtsrV
 Gv11DOW1XWoatJ/MPNgdV1UXP2MbWlbIVeewryZSoeImP8eewpUNsyxwflC2wDQCyJU6rS52yuc
 ewILtbO9kcZ1efx8T4w==
X-Proofpoint-ORIG-GUID: _IA4SlxffDx0FiKXBnQ-Y3JWHVPei599
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250060

Hi Krzysztof,

Apologies =E2=80=94 my v4 reply explaining this was accidentally sent only =
to
sashiko-reviews and missed linux-bluetooth, so the explanation never
reached you.

QCA6595 intentionally omits qca_disable_soc_logging(). Its diagnostic
logging is configured by NVM, not by an explicit HCI command from the
driver, so this call does not apply to QCA6595.

v6 adds an explicit no-op case to make this self-documenting:

    case QCA_QCA6595:
        /* Logging configured by NVM, not by an explicit HCI command
from the driver */
        break;


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:25=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Dec 25, 2026 at 10:09:40AM +0800, Junlin Zhang wrote:
> > Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller.
> > QCA6595 is a UART-based Bluetooth controller in M.2 Key-E form
> > factor. Power sequencing is handled by the pwrseq-pcie-m2 driver.
> >
> > The firmware uses the "gn" prefix: gnbtfw for the patch binary and
> > gnnv for the NVM configuration. The chip advertises wideband speech
> > and valid LE states capabilities.
> >
> > Also fix a whitespace error in qca_power_off().
> >
> > Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Same comments as v4, v3 and maybe more...
>
> Best regards,
> Krzysztof
>
