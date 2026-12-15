Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348311;
	b=cgTmDXPdJ1R/3joZU0vTC0OhfGM3N3fu7pT3MjXO2yqshRilS6PL+jc7WWCXmeMSjLm2
	 7mg7cz+tk1/xUED2hX4ZM90KYWWjKIsjys4/OArBeb4nSluiaQ103oliWwjkSjHF5GmSl
	 El9Ijih6ViDBL9KJL+FUGphx0plWSHP2Zd1UFk1CV2eq6hakOJ2BOWom0qzSD/aIpxvBE
	 OSy09okWXZHNLsYRq31NDg2RTdevyqFVHVYVAxhXqOZZtjgk0VHemKWTqhxOk6lm0jD51
	 R2t+37ui+o3LNFTCWr+BvfImEiVAA+U5+GTImwE4jSAjSXQG/Ze0pcpRGf35WCpxWCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348311;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
	b=bEVfQsvu7GASSf4NbAYO9heu3+wF5QUkhozKNrfnn8r85Ru/rwxIXZPG2g1/Vm0JWO5d
	 YtKAK+R3/YRlsRCnk144RC7yHLgRqlUqZoaL8YWDMVnuX+Hd7fXJX9L/KfBR4IhuI0IHS
	 H839QQ9dfFxF4+1lrBN2zmF99XY7rbJnguqcvLuoNyFFKFUS7B5UVvw1iR3mc851lTgRT
	 PzoLl7TruQMqZlS0/0KlloZjlsoxVw91+yG8Z4OSFRgwBuDsniLa4lb2ChTh0i4ROyiza
	 tjibllDQvhbSJUoCW/2aWcso2OvSm1C7SIah7YyraTfeKbjEiLHWju20z/MId3f4BhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cD9dk7lt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401A4606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 401A4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GmnlS2Tr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cD9dk7lt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD183Y1238284
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:25:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=; b=GmnlS2TrCLFpWyfI
	nbM1trbUbKHlconZmttqy1GG3IfBDCpm5BFRnf5PCwUI0jVhd1EZSiAP5eiv3/+M
	aFh4MjQ4vmK0NLFzux6gOk+IkH35j8K0eJmPBTCFG8oXBPtQUtpeon4ixGDs0o6F
	xvIjtY9zZwIP+lOh3LK7BNLBQafUUoSKgOQq055+ycwb2f4M8B4pvgl2c+IThXsf
	e0UDSqVvHX1ipN6VsNxMQ9jZ3yFsayYr+YluROc8Yv4gExhXBGaK4Gzyb2w9A5qB
	FayTSMOg3gNVW+Fbb8xzKrAFZs0gRj3Ek/8rcCH1A1LJkWdqyu7IWP8tey3949ro
	Zlq2KQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjm9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:25:10 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17b9759d2so14422765ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:25:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797348309; cv=none;
        d=google.com; s=arc-20260327;
        b=gDI8sSLEcnITaWn8zKhCoyhVSWnZP3yhqYaA3DP2pGokvlCyTg9F7V4iWmWtr6N44s
         J7bk7rahrSkm/ELWcsFlIp4LEo5tRfq4eWQRvIp+t/Gw2FjpxcR2JqwplDzbOTmcivLV
         xOOAOB15mljQNlnN6oSsdxLPXK8bBBI4Qov2B4FADBloRy5rweSWbtTOtlPt+dwVsR+c
         5JvstIF7wEFGs/+st0QYx5fsWpJCC53dTb1bV/H9IKMLurTlbjL/Aya1wC8DToYxSBw1
         8A9ELjiaIklgfOodwvniRkDWEUx22nzOql8ODjoJZ1Pma8gsMg7udPwT5GUMTEivYyl3
         XIZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        fh=Z+jcGI3Wu7OhbPnzt8zf4kX4uh7vW4flJrxjcjrM6zE=;
        b=KUaQWzETtpSKrP77d2TrTe7DQuxhlDAVg2Nh77A6ObIUS+k9fWu1v19xlmXDbxK0eC
         3G7Ds0MS8NIICo4CO4Ev9/XidIoMSsPFMNfVSxk03QcIXf9VaGRPVlcmlqQc6lkwVDbR
         yF7ZZ8PzxnwAFXXC+0vR85/dZc4BCeK9thfpFCKLObywtk7BaXqqm4as17tjK2pOC07A
         p/MWa8MR7X4nF62hE95h3Ptwx0Nr9saSC5ebQxvDnVSUJsAOLVgcr4OakQmbVBCG2v23
         iYdFHhAr2p8YCKV3O4CLP9eiu0VYmTQvLN5DK67v98+nPnR7OteV/MHTywZIJFXR0O/7
         R1jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348309; x=1797953109; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=cD9dk7ltzlbU99wB49u8PCN0H9OvuQOqhbUcbM4CpJ9O69JmepV0lfbwgAFcKUdO4y
         p+tPC2l3i1W81L96jXEyWLdBktJaqxDqWH3ZdaYNXZR1E/Ryu9KeYqhI6lICM+f+a0Wg
         MrSfue44prhcf6DqHm+S+U+0+Yw0Nc9Ns9SGeM7n1jJyzPDO/zbgOBOet45OH9muRCMh
         aMx2576ttyyTMJDBUKMv0nqS77V1XOsuLS2vyme5QaJ1/WPp6JFnEI2QRueW+/a8QZXW
         ljVHa2ZTUVWzTXm7Tq3dhzXiUd9FWI5kUdjMuEdGno9XBwAZcuhfTThXVBrCjksCBdwE
         NVwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348309; x=1797953109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6te8KA193RbM0JCJ7Wlai22oqaoIbiMQhJEOKkd141A=;
        b=si2fj1UOmkTJfdQk+xPEkh67iJFCvzY+cfcw9G9ivO5+AZi8l6F1xMCFW2pkF4i5wb
         Gbs/n976B++9LrTVw6fn+jZ2oNGu9wgzywr0AzAOwZ3VNfS+0DNEAh48dYJ5byC2S31M
         3+TsVX28A91onsKxVkzBUlJt0641EWW1J0yp6gv7WgWVXB4Ti4z2WdrR/hYgEXSx+mmW
         wfsjgKORE/+P3MwITI7cpSg3YmAk9xRVmb/HweCLCRU3+PU+6Zp3tYyLYMDi6uH5tnNP
         g6tRkho1sjK/JPxfiXn62F1H8C/onmCfQbNR+SthMjzLZdGudeuRQhuGJhfENHiKQ8QJ
         WPaA==
X-Forwarded-Encrypted: i=1; AL+hErHnH3G83r8hHZ595YBp7QMcU4AYygDplc/QcQHDMwfXBpjdbM3Jy/C7WPtILOcxNUeoMbESKTCgkqircEvB@vger.kernel.org
X-Gm-Message-State: AB4q+uGcP4Qb15Wb5M3kShXnI6rMy9C18U2DQZ+YN9ff3eUJXZiopByz
	7JeibqjATzaDdOimFLUUqufI+h2qQ3Ky1KMX0ZmMxQugzwbnb2N8wLNCFVAMVOWb3hHYfegZfJg
	aHJIwuOpcFVoSp7GTxyU5JCJ23TmSlyAESqCsL5/PYlB+DWhlc2so2OBA7YEmO7vQI7ILEGFs3g
	Trz6m6FdxzBhDvk7SCJ1ic2NGpQBo9RLAjubOPwpC72vM=
X-Gm-Gg: AZFdTZemuB7yLzdC/fgoBV2GWEUqOG6zxEm/sXKgupRsKer6DHOCkyEGQLeEq15oOWS
	M7ySdah3g71dErwTR6LqTvYvjuwMkg6tPCI1nqmHzFKuAcX2ZKfAPH9tb9FApx9Ewocu5CHaX8j
	h9vwmBquBuIOEioxhU7l5rnqJYP7qlful3HW0BPPSt5XiPovZtNPzV2tfenlO2pMeSt2WH
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f504802db1mr29497485ad.31.1797348309028;
        Tue, 15 Dec 2026 07:25:09 -0800 (PST)
X-Received: by 2002:a17:903:2ce:b0:2f0:b56f:d865 with SMTP id
 d9443c01a7336-2f504802db1mr29497135ad.31.1797348308404; Tue, 15 Dec 2026
 07:25:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com>
 <85e8effa-dc1d-441e-a721-e4078388c9ef@oss.qualcomm.com> <A12AE726-6439-438B-B9E8-721179C47710@mainlining.org>
 <ax-ygsVKYVAGFGU-@pengutronix.de>
In-Reply-To: <ax-ygsVKYVAGFGU-@pengutronix.de>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:24:57 +0100
X-Gm-Features: Aa3M54qevu8uVUMgiVpYRuZrQ2YSR9B79SgIBKEux0hvHyCIBkvwWxIos2V4JlY
Message-ID: <CAPx+jO_D+RwSHBFpKGYqzctLQa7nDktZ5ecWG8c1qv_ucFZSpw@mail.gmail.com>
Subject: Re: [PATCH v17 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
To: Oleksij Rempel <o.rempel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, akpm@linux-foundation.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Bradley Morgan <brads@mainlining.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: NJXBUo-cNVHVegm0h4MflCTqXrNHDbTc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX9+4Arjix+7Dl
 o34rG13AuNket4ST0XBVLu8UpDVZ9Zlnc75qE1MLy25Qlq0NSgnzR4UL+hOb7A2hC+j5QjD/352
 ZN/CKEZQ6UY6cYgH1tP59yrQcNjf/BYtYEav/0AHVXgK4FlVwEP5a/LLN3DLbPqPUN4nwMq5Csc
 2dUjGfOAfHThvX8eWNx6+Z+qYnH/wWhnf58Mk864jE6PE14arub4jFNuMdvajIY3RL1w5sAOHQY
 EohVCrTQAViUgC7eA+lo42tdhUJajE8royQLsPA4OJyXvECUoyp38/9549YB97Ii3vczqdZWyzX
 HTsbl6E0aPW7593ytp0K9gBMrMHrKWUPeOgLrlYHgMZltAhajqJPIYRsPCZ0qdFfI8+3KGUlJZh
 RDILPje35/ZlJdnLJB3MKg2T8fXLEeVWjHcLp8HA7Wdza6w1YKlamz2OPhMavOuPEZyuKhWmcZ1
 IHCPyLE1WWgqs0GuvMg==
X-Proofpoint-ORIG-GUID: NJXBUo-cNVHVegm0h4MflCTqXrNHDbTc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX/Ayf2pNtyq5Q
 Hy3EtYHWsPpnTsKNYD2DUiqVMz/CeCHQUL2IWFAOPTa2h09lcniKYw6Nfo7pq+lhTH58EpNFGQa
 VKHHsLVw70bd0hHxfz67HdpnF5yThEM=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b215bd6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=5rNmgTNk1nC7loBa7fYA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

On Mon, Dec 14, 2026 at 10:10=E2=80=AFAM Oleksij Rempel <o.rempel@pengutron=
ix.de> wrote:
>
> Hi Greg, Andrew,
>
> On Thu, Nov 05, 2026 at 06:25:29PM +0000, Bradley Morgan wrote:
> > On 5 November 2026 18:22:07 GMT, Faruque Ansari
> > <faruque.ansari@oss.qualcomm.com> wrote:
> > >Hi everyone,
> > >
> > >I believe I took into account all the comments and got the different
> > >reviewed-by tags from the different maintainers for the changes touchi=
ng
> > >the files out of the scope of the 'reset' area. Is it possible to cons=
ider
> > >this series for merging ?
> >
> > This series looks sane enough to me. I recommend this for merging too.
> >
> > Let's give akpm a try because he does loads of merging.
>
> could you please merge the PSCRR series through your tree? I wrote it
> originally and asked Faruque to take it over, so neither of us has a
> tree for it.
>
> The series spans several trees, which is why it has not landed in one.

I was expecting this to be routed via Sebastian's tree, any reasons
for not doing that?

Kind regards
Uffe
