Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260866;
	b=IdLQ/BYQ9LhC9kMJUjoY8crrV2BLEItlt1JwkqrwZv3OIsJq56aK0GUFPtn75xjYzWDd
	 71lVFaxbLTBYhAxNxs36B6ibrWcFklej01U45OHxHKUcAwldiytIfkjgWZqxk3JI2RKd5
	 mf2YGlTpUBhTtpwBt5gRcbDv+QUnFqVL22rYb3QV/NDpBxYb+IJKme3i+IldptahhQaKs
	 iXS+nVQsLu2i3CYcx2UX5C4ebcs27B4lj77ESTRXSy7Dlccd7Rq62VaN7lupnL0WLnffW
	 oEwk+ks6uhTNnYK5hfsL+qYuuieh/ghLuG4J3fdH1ILW1jBpZb1CcOenS/GIi8gRftQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
	b=oOs4BaRjEWGsF+1fd5vILoagJw1JfCfke7z/CmLP8j7xdPi/xF08DKD92m//8Xr+aIqt
	 LVFdT4+SNuSzhFzwy6TdCnIoEpJJPXkvLtdTLsJeTgPxqHrqyo4Pw9yaoiwQGP3n7Cb7T
	 yCC6OH49owZYndAku/wwYcq5gC2Ymh2yfllaeyK0zHH4j1SjIrCxsGDQY/yWz3gmQIOmp
	 1YkD8e+oGJCEh0RHidbi1Yqj8JPSNmDPyPmxOYtUh1XtHUVi0UmL33mpLHp/TGFF2AeLO
	 cy09zqKv6nTJqLdtXCszJDUTcCHkp+BveBbrMXgPPjgV5teYYLlqgLWFX/hsCspXjRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VErA41rb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQgxBlJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8482606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8482606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VErA41rb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQgxBlJz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxGW1919341
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:07:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=; b=VErA41rbpINacFpC
	A3j9CpCP1chO39Op+El4sp3CFUeE6XlmfGjVv+QEaP3srF60oKOx9bP2QYgVywzp
	6rWQvMPgy0oZkTCdUal7jdsMmegD4q0nCfstcdwuyMLzfM0a7CFMJg4Rz4ejWLID
	ND55DE+GL2zIHlR5Gl9q/3HZXtE83i+9UujAvEE+NtPGvGgqTdqn58STbGiyN720
	4au4ygwRhpbJAoCwJNgSwGlaEswTX3Ws64BQ514obXIekltYjk6NPWCLUTIqCuFu
	6h1/E59gDKfbwVweHD6gs+JUgGOrcOgCKfd2PlN3i0yFVha6hfAG032RG638B+Q4
	jL78Mg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje9894d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:07:45 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923f6e82993so36108386d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:07:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260864; cv=none;
        d=google.com; s=arc-20260327;
        b=dloiy8GhlRVr41/3ZaLVtQ7l2ZhvcEMoOps8cp1rG7hhVGMYhkFit9CQakD06OR0SQ
         KBDrZFAtMSXBmWJ0UkVZ9bZWd7kQ6hjW8DPPykfPIGv7VIh579aMh2onr0K0YyqV4N5T
         GBjPTuwnRqGr75fizYtWB0R2KMqi0nmN6xkNSJqvmz52se885wurhSNDJMcJoKomJKuE
         tGtFgKKBLYRGMdgE0QN9s4ZIzwfJOBNyL0utXg+QN3A/k7aPfv5GZ7DFa9yP6jdlZkQ1
         C1ibXVN5VtbvoHYgwFKLs3TVWqb92+NN29xPN76Tlbo/tkmH7saebm9Rx2Bzi7gpGETA
         mWcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        fh=uYGjJUcKk5bSb8g0qL93JCh42b23j46WcPchit12lFE=;
        b=WqsMlHHnHR2FPQqV+DTH2hO1llvdHxlRKNV3PEQQE02juwS+Kym0hwaXnu/ZA010u3
         tSnYMBBzEwvD3EbFAXXWKqap/oazgmmlMl74+6brTshzs1j18w5Bytl5BCi/S7dwnarc
         etzQoiiTdxZhRmnZVjVE2VBpDXQ5b9tsn2U9HLBrTNF7UFAI6HVDhifs/3/ofdkbAm9g
         TBy8iKnN9jRfSoz8bGA6iheqwr6OU/X2Hondey9nPdPyIZDsLdJHSrB4MSdpUu1byR4d
         ZsJdbOcAE+QUEHZa/9FOToBqWdt8tCzl80x9w4TSSkru+Egt1v2JOCH31RbQAgiPBmPZ
         Pvzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260864; x=1797865664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        b=BQgxBlJzym4VUau/68fpcL3+uLG9Y8m94Tf7dPJVPt/bfnxr+6TidSaJa9bqM0aXpa
         Sb5zliEuMWk6xRK07ap3/YQQEGPGEThhBafXGN5Q1JumFrBy+7po/wbtmw/3bsbGRpl8
         bQexi3tNXCiD/SpIJqWJJPDiqrLVcby8c3N1XpWZ60fCO9fTIu2tIjVH4wBNhVT5pz0o
         HcY+J1eG++pSuxKWF1ZrjQYDGZbmcGA+pzwgW6GUzfBuo/KQBeAX8e6CqS5TqO1rbF9d
         ksJzIAihy+EzJUXH1lTpopD89swzu4jDYUWIQpq6G6s568Ot9ufNf8SM8h4jEewhkf3K
         xI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260864; x=1797865664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LGaGAO1LfJXpfx4wmPlKVBUUJpHHBvY3sHZuXHvmpQY=;
        b=QZHsYTJBKrsDeMwA3NV5yBujOuvq6fVjxi1o2OPyXStpc88i84REYRsjv7rujMkD49
         ADLIoM5GeAsaFpWqOtahablHrmx3cOiHdvtYM6YDsy+l95Dg0mR7LX13rRQHYM8qySYF
         aGZnecdadpalZYTTt69EAmsQg6iZPDgPwm9liTguY9m4ibLzSSf0wHhkHCDQaRPBaxgZ
         oyVeK9itmhD4R+TJhEhb8GQKvHwP286y+O0wXlUHNEMs+SzRj2KidTA4wTn7MQZiwfQe
         rb2MbqAiGi4+SwZYz3w0ELYsMuARnCvjXmiNGYK73HCt2TCdvz+4tNgfloCPzEtH2IiA
         hEkA==
X-Forwarded-Encrypted: i=1; AL+hErE/LDMAjw1vDjxNUn+nUEydRMeNCDA36+0iGSWZ55YW+djrxTZNVyeZUbL+5ohkAmxAYfZT2+Ba7Fc09+Rp@vger.kernel.org
X-Gm-Message-State: APuU4Z/JbpADNx6mqYjMsr7qs+qL4J8RxyG+MZrh0t4F5vAxcD5PFs76
	jZfJfziQSpwC0P8pkvONBnlhOM3wNRYS+fsqRg/Q15xsR88zjMfHlsWU7KMorb9/UOh2JrPYY3e
	OJa7zJWr3I8IcU+zuC7UwGpZUf7rn11man2VTIL9DIpYQPwmPxzFUh6tghCKSx8mIhrZsc5uJ+c
	iMVOapg12j6Iwdqd/fDg4rI/Qekn5+7fs5RrfmHNN3KAQ=
X-Gm-Gg: AZFdTZe2XChwTi3srX8ufgHTi7IlZH79JQsk7hld9UsOMh3CAiYHYNUWD1E8mRZ5coH
	ADD2NArnk2ZDQfbKJlXveAwuykbf65n1G2WG/L9MokyetT9RnK/FBRrGGf7pibZMOx5plAEYSy4
	SpGORBR2r85Gkh88YluOLGipuPSsAt7twhXuOkrBPzZ38fT1+QN20PkLJ2ArW59bltvih4tMbLT
	Xp9vRSs+hqpp0/DDqkitQYb49/O/4bkiOr/rbe0CYPpy25PYydJKVv4HyEQWyHEOT2quLuZl2v0
	0DGAKqa8UhClGG2GDpUxdX294AaDcuIptAD6DcA=
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id af79cd13be357-94afdf4e48fmr1375211085a.76.1797260863880;
        Mon, 14 Dec 2026 07:07:43 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id
 af79cd13be357-94afdf4e48fmr1375202485a.76.1797260863251; Mon, 14 Dec 2026
 07:07:43 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com> <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
In-Reply-To: <867b195c-81f4-4abd-b8c0-ab33704f77d1@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:07:32 +0100
X-Gm-Features: Aa3M54o6Fyku4370lR7uOn7sw45G-vTmJWzn_gMIAYQkjeRh5u8qdQ9K4wHhiJs
Message-ID: <CAFEp6-0sj6W-vgyTL4jJ-1FPe+D-kzFhYgCR_=fUr_KEBJvFTg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b200641 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=w09-py6kLq4Hnh9PzwEA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: gtIx0DssvTtt8BYPR1dp6-AizG_CSYIQ
X-Proofpoint-ORIG-GUID: gtIx0DssvTtt8BYPR1dp6-AizG_CSYIQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2nvQZfrti5qf
 fbFXsQo7X42YHB7QoFy/l+jFW9kNpJHCS2ILE86jAw22hNeshlvqJEeiIGe59hLEmriuO1GMwWG
 BEzVRTsYbeT4CYu6lIs8aECcknG+Hx8J4Xf6KQzdIs5q4oEh2MrUv1ZV5yC5jEd2JzudgPLtILY
 U0ImuFPT3LRQd2MMzp1TUCSfFVUwkqoib2D4CoGW+OOCa5s0KYK3tx4fDc9EIeb0SBuhrTEg5JO
 tTel/eeAYXBZhIcHcO4sLHq1YXQar27qzH6YMu/QHTz86k0+F7zvp21+5/WK32A4KxNZMKbYnz0
 non4vONDdGGWqT1uXWmgl+Vqu5i3r42N5kinYTQwW7eA2TA1PswoAb2bpbTv44BqNvxMBxGJp79
 B/HxsHYQxXhFASdVqhruAWavLFT+Szi0Z1djBEv9RwCqASdUdW008fZ/JA7aFjhORuRBGP20HIH
 LaPz2Ihx7pCyaU1NYmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfXzH1N5QkhwzxG
 YLyeeIoxQEcsqXgfutAxnArMPneqn13ijx3U5qjO9vL1+wgDaglJKWRU250pcnVAhbaJMGnsaHk
 kQTsN4RKKZQUEyILjdk7ogAKxG7+4Pc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060

Hi Vijay,

On Mon, Dec 14, 2026 at 2:52=E2=80=AFPM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/11/2026 6:16 AM, Loic Poulain wrote:
> > __device_release_driver() drops the runtime PM reference it holds for t=
he
> > device before calling into the driver's remove() callback, so by the ti=
me
> > cci_remove() runs the controller may already be runtime suspended with
> > the CCI clocks gated. cci_halt() then does an unclocked write to
> > CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> >
> > Resume the device for the teardown and drop the reference once it is
> > done, skipping the halt altogether if the device cannot be resumed.
> >
> > Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
> >   1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d59=
9a71b9c60f678c2a6 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev=
)
> >   static void cci_remove(struct platform_device *pdev)
> >   {
> >       struct cci *cci =3D platform_get_drvdata(pdev);
> > -     int i;
> > +     int i, ret;
> > +
> > +     /* Ensure the device is clocked before issuing the halt requests =
*/
> > +     ret =3D pm_runtime_get_sync(cci->dev);
> Just to understand the history here, was this path never functional, or
> were we simply relying on the autosuspend delay keeping the controller
> powered until cci_halt() wrote CCI_HALT_REQ?
>
> The commit message describes the outcome as a halt timeout, but on some
> Qualcomm SoCs an unclocked register access raises a NoC error rather
> than being silently dropped, which can bring the system down. Did you
> observe only the "CCI halt timeout" message on unbind, or also a NOC
> error/crash?

It's because of autosuspend, if you set the delay to 0 you'll hit the
issue. If you look at generic __device_release_driver() function
you'll see that there is some runtime-pm toggling/logic happening
before device removal, with large enough autosuspend, this means that
the device is still non-suspended during cci_remove.

And correct, it causes a platform hang, and watchdog timeout for me.

> >
> >       for (i =3D 0; i < cci->data->num_masters; i++) {
> >               if (cci->master[i].cci) {
> >                       i2c_del_adapter(&cci->master[i].adap);
> > -                     cci_halt(cci, i);
> > +                     if (ret >=3D 0)
> > +                             cci_halt(cci, i);
> >               }
> >       }
> > +
> > +     pm_runtime_put_sync(cci->dev);
> >   }
> >
> >   static const struct cci_data cci_v1_data =3D {
> >
> Thanks,
> Vijay.
