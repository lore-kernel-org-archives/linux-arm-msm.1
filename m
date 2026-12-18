Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587746;
	b=GO4TqK0CO4HNIZpN03Dp8U+F+S2ztwi1tKoZ7NdJ9iQyWqhEg6OWvDCudoV7WynySLt1
	 vmpEXwmanWz1JYYWLHx8jGsP0GFudf6mZMiqHhOIhcDDks8bnX9/CZKMrz15hMU6PeApO
	 9CkOiV9batmebBNVvrOSm4hUD6iJgKYX0b4SGZZWlQF96Q36qgwaOcnO4MX6AstVgx+Jk
	 e+u8vbb0ECyN24yqf4nX0mVba8a7c/etsOZyuzgFx83+dyfTiXFjLNpoI0j4k4hf+Ir8t
	 rheSuqsi6agTNoWejEaruYKSjgV7rmb3MMskeySS5c2NWf5ol80OjeqQbTM4V3CY1Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
	b=5O3qyT8XCf7bJcVPa3Utb6a1sBZaJ0wRScJErjlZ+PN9A8+r3CtCAJpiJMAMNNrZAyGP
	 78pSg1h0zm54mS6BLckmgLWnjK4Ss7S+e1cu+OPtmnI5FOO07VlQfhF85VpOIBXjgX2oR
	 aCF5EBS9DBAMaU6r5ass9pKxA6/l0fMAIzJFqF4O9a84cViVQMTjR9RDrXcHwVWRZOxE7
	 BtERK7zwP1cRDT0Slow/wjvwe7uioJtVVGQ1uHPC/uvsZZlW3bPjlcvM4Z0vJEc4aSJaT
	 lVqg65F9zYq0mdj+lpfaT35fk3GUOH0Fb+bQremUj+XWk4lZ0+rFrNOkpFdrNL2wOEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0DVT5Fo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUjeHgRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26504606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26504606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0DVT5Fo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUjeHgRu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsHU2852075
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=; b=P0DVT5FodkMc9DSv
	Awk2zGv7DcTqPi8WNiexbC9tOwEnROEmq0tc6cq542BMaFFBhXUQ8p5iyWA5a/Cx
	nsXHX3udqhc/R8yR8Tv3gZhefyQMW22j+g3lsDiCeOrU8/fFhPPoS7SDcmDUblF+
	yZaTg/7+bkP/fRcJ8+AOX9XUMNLEo2L8RAIvTCcNkMyl7MTZax/NXgMi3SacOWTL
	LGcPpuDBEPUjIAyyVEp//znb2gUF0FpDTvmfibUHXnQahHVm2nOxbN5wQ/ftwo6x
	H58Y4wxkybRJye5+MMlAAWDnhUiV3szNxLapNpoxbWq7yVp88aAeVlZ1r8zZqcRB
	TCBbig==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8tv6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:55:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so512643585a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:55:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587744; cv=none;
        d=google.com; s=arc-20260327;
        b=Bv6nKaRjijyrh7YMuiEsJ/h6YKW7mOGay8v4neKcxsJSoEBH6zWOuZzVZj87GJSMty
         lLufAy8xVQs33ji9nP6FJjrxkG3UobFPNnBgpO6TeyD4QxiQrfAh0yDXOy89PVldbDB3
         WJsH2qgEV1RATgOFtFCrMWUHp+MCsM5krx9JGxl90CmV/GVbfYR2oozD+qkMIedZQftK
         RWv7iUzNumIqJP1cxGmf/ancN9kVGbhOd2Y17NHv3kJUqyLnQIUwVRnK2IVEL7ddr2EG
         QprG4D+hcq/P7urPDlLUSGF5abbhvuypV3S1h580EC4X6M8k94ZQ03sGzdtli+1Nfd9X
         kzyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        fh=0mayhneUB4SuFTgCFYReEPoaWykwb3RCPYRy9+ood2M=;
        b=Hq4HbhDZyxEoYHbZCPBGN2TOGsbjeXiBXUXfBsdsSZCNTqKGVk+v9rOEzo1wyPgAEK
         M6HZXTF1JLspFvi7ecBlcHjuoHP32x6iPOdHlnHsuGIPAhk5Uqg9ma+6e5LdMjmEB3iF
         bD2i/v8nW3fkWbRfrkgbJ1O5d+ckLddG+KhIq0acvbZS4qudhVV9YCKaIl1+gKGFOF36
         I2mUmO7ynDYy/MxGG+4um/qyntdTbyzmAodLRgynPjFt8CxrjJff2VsHic1f35NlOrVZ
         WFtnfQEacp6UvFOy23uQVNHdm/xZoLNs5iN/KCKSX+f8g6V9439WpVOm7NFmLce7678b
         IK2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587744; x=1798192544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        b=XUjeHgRul+72yJMrg5kwy0T8sj6KbWeEWb57XQzlcN3hUWNOgOswVLwQgBLSKBlID7
         jWJcqgF4SPKTWz+VsAgqjXfQB1Nyyx+npuuxj6Sa3roXti5M7Zep6oNt7jOUysYAwu8+
         5saVN1JfAZCDFHbR0veLNTyhszrWRsZo/W8jTXTsF94Y/V2cDGvLMFbVeqhxgTQVX4Is
         PnQfGsb1+Av4ppjCEsTYB3bmgkdmEq+ra6MEo8XOi5znEzwM1xwLr2A5ErKkGeo2mBkm
         C+TjF4U5VtyN6uR8n6hsQINq7jOkGh9So5BfdTr6UCpLVx2EDl3kMIM0DLBHMdHyveu6
         5UNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587744; x=1798192544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        b=Tsm6cAzSt2ekLwJyUsHnKr98ET4P96iQ+siX/5dzvvY2HtSf0j1pT1DjSX8pk4lOXc
         YspK9ImcfJleXgGvI6T1933J8yHfDq0fblyN8Twyv3/vtG/6nN7wWEaLsKRJTCPaXoAx
         iAqLNZbNC1OsANIGFruuEcnVWTjYp9QpFBJ8rWyF1YUwZXyxO0GPaiSTErGiJ2s7gcuK
         FJiiNbBzM78L8HZUlotrBR6OMQm3nb+3OgNYMj7n9nNPSfrPWIMhgn4Y7zmbQPxAfv+B
         8DKNZebTB46j84memNpeuGVT/MRynYEPZb/3uEPWohxHm0v0gdL/D2m7ISj1FAGkeYEN
         bqgg==
X-Forwarded-Encrypted: i=1; AL+hErEThS9lQnMYSDTTtd7jD4+bbxS6WKHyPDT+U2vjsnHQpW8zB74cbRwOHFMeH/CQMbWMAFiD6nodrO+mbcV6@vger.kernel.org
X-Gm-Message-State: AB4q+uFPsPf0aQNriscInETBVE6uBlzE0aDr7nl4Wwv8O6lmIlrigdSh
	Khy0gjqa6BTI6cKc/uLpbwTyZPDwwjwh0CM+RS8hqnFdEpSYdA02saMro66qPG8jzlyHRxmYi/c
	e1DOnrP0CTiBFCEl71+/FXof0BzczXcdu1ZAXQtcSqEE1f5ySi+7v9lQqqneurDEgSPy9EnP57F
	xHyquhGoCdfCtm4OJi1dnkZJKHxlWxGhSrjKqHHoD3OH0=
X-Gm-Gg: AZFdTZc0IVz5I6SpSN9iXEI2bCylkSLQ3r0LfInpPY7AT5ivnKVEy/1fcSAKEkPMRZj
	S2oE8dj+uqAkjMn6RbRoWRLyIbIbqBBUz5joX/hEvdXVrKdh/swKre6miy/YHOH4VPq00ReF8zy
	pHikDjs5v2vrx1mVTdXM06T28KpENFQYb7Qe3yjSduFN0UMpHE7zPbbI6P69L0FleqyazaFzRa6
	4d/ohv10Vukx/sAXl4Tb5Jnwf/9U/0d8HsIlwTdT7/UbxGuYhoM/6v1SqBXw+mDBMJdK2GFiC6C
	t5Oh6AZLo84xf9qv+dTLOAcXTE1q13BGS+JsNFI=
X-Received: by 2002:a05:620a:944c:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94f131751demr629715585a.51.1797587743722;
        Fri, 18 Dec 2026 01:55:43 -0800 (PST)
X-Received: by 2002:a05:620a:944c:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94f131751demr629713985a.51.1797587743273; Fri, 18 Dec 2026
 01:55:43 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:55:32 +0100
X-Gm-Features: Aa3M54r9QoSBbexo0ho8VO-APQTqhuh5FkQTeaF9u8tMBUHfe4LyiwF_iK_bUjQ
Message-ID: <CAFEp6-3vC6bnG+DXzfB9yswwqt153n55z+1ctA0sF4gzFukJfw@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: NrdGRzPT6M2ja2jEx6DBzSilBQD04kXw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8iEw3TdVzg4c
 57rze6sYrgOIBvAjzWou3jQRkVdWm/CBWcnNDjx+jkcQVEk5F8iDEWkp1JmwxsA3mKvwMG1R2Ma
 sAT8El8pICfsWr2xRA14eA8Xyldwdbc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+ReWxmdCTtaU
 r3f4HkqLERV5qVA541YQ2uh93mBm9HcIrqjvYoqAXA5mhSNi88i4Ihhz0kk2CPzy3vXkp5yRmlH
 /60ro7sHmSaoKC9L0or4sFqjrlKARZkcViVbI5Ve6m+R8qQzCpwPGOKuRK1x2F+Ydy7gsUwXPYH
 v4f85Y+mVlXdZ6mDy0RngQdQ6A1KmsHe/ar7UujVq7RoaP+5r/AX0FPOhY+LlO00EqhF/gHYvk/
 XVRAZY1seScmn61V7FWexm00FE1vfp/xg0dw4WUIMcW3IUG8AsM2tGN1gO0wg7dHEsUl+GRW0Yz
 KOZstKtvX7elDN93nGOyLkwsX0F1Dw9yUy9F643/Jjy3jtGfWxPTotcmFxzsEMC4hb2qFpUOQo7
 +Ku+M3XRZgQF+TVdhV3Axfzzvc7/rL/lh3wMNGSkLXbUNXfO9XWbdPhjKuRpN1LkJAuirU0IkWW
 8TNbnPoPnHPjGo4PqUQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250320 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=f6HmbmUWzevSxzM-J-wA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: NrdGRzPT6M2ja2jEx6DBzSilBQD04kXw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On Fri, Dec 18, 2026 at 10:15=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
> wm_output_map[wm] into "line" before taking vfe->output_lock, while
> vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
> stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
> index vfe->line[-1].
>
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>
> Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version =
Titan 170")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/=
media/platform/qcom/camss/camss-vfe-17x.c
> index 9606236046629c2210740d829bbf5f55cbc09f1a..11a1a18dfba1c156ba0dc80f0=
02729cfaf6339ab 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -467,7 +467,7 @@ static void vfe_isr_reg_update(struct vfe_device *vfe=
, enum vfe_line_id line_id)
>   */
>  static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  {
> -       struct vfe_line *line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       struct vfe_line *line;
>         struct camss_buffer *ready_buf;
>         struct vfe_output *output;
>         unsigned long flags;
> @@ -481,7 +481,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u=
8 wm)
>                                     "Received wm done for unmapped index\=
n");
>                 goto out_unlock;
>         }
> -       output =3D &vfe->line[vfe->wm_output_map[wm]].output;
> +       line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       output =3D &line->output;
>
>         ready_buf =3D output->buf[0];
>         if (!ready_buf) {
>
> --
> 2.34.1
>
