Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045292;
	b=zKmu2sK0pwG/vfAoszhgCrraXB2Huzr030PO/HMD/36Xv5Q0TYnOCK3YHg7jMh5BSHqs
	 G88Is9S83+SkHWgiXx6TQ5+4XdOdMYx24uGVVSQn9etJ3/XNQxDKt0R0oX5mgqzmPcQ6x
	 NrlX+OZhUUzGKZvtPVZnTPyjrulRUFBNmjfIqL8SNRL9X2SCkWxJWyyPbGQ5xoyaeOnpL
	 B7rJOypRrToF5GN3q0toNGQ2CXxFbxKG4rCS8mm9mGSWVUKYyouMiGywFsZP/z/xfinby
	 sCM/hPDxvhTXveztLRvDQNOGfEOT6WjurIWiFlaJi/0Qhm0elkQusorhP9pJAjKoaQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
	b=uo8PTELu+O8Qw9H/Ed7lczZs6c8iLLuzstpV8dNHiTqxPySfb5WlfT+DMwpQ6EpU2vev
	 ii22FNHRBUoY0Y2FSixl4AKFKZqXDUbHiCmENe8Bi68dO0UK0SLBytBh0gk+SjoNlQ/T8
	 asnRSlnVG02oLgAi8p9AfjNoPc88Xh5OAougBG3P3HRXO5A/SqyalBhO+MO+35Q5VgfXu
	 GItdvZts3D3r+vf4IHyAAoJaCj4fb5eCyDSSYVkTcmjHt94Yv07rUDzJzeET4C/kAtICe
	 wn/H61H3hkwoIY2nPbCk2jr99CXg+8IvJvRt5AVha2djwwqtfRQVrPT40O+qxr5WIKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JR+uSJDR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A6A606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A6A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JR+uSJDR
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8DOM2857726
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=; b=UqaZoDwPI+NkjBGe
	GAtn7eyEdTe/T+ZO9OfwE4ZuiZq1xkWPIZh2TwVfv3ulTgHuaFbnrqKf9EJiDaCX
	fs+wU6IEtt1Un8ak1umkXSjsoz6JWS6+VjG8XIz2DYm/UcHZLcdD+s2xXmzg90l/
	eb2rwLJVzbccHUSEG6Otv49cBJHMVhkDC/rNw/WCmpEROZhzwfCE99teTOSkTuww
	kWvFpJD9nqU1Vt3x0nGoMx+cRQcvpl7T7j/MbIMyTnK7d5AbisYRgcCC77+N/sMa
	frPBuiphhgH7G/YMIjx3AgTHLx8nGo8xfYEKqoeOTwN/hqFihnsgUxH2mH9mfX9W
	9vn7RA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ryd6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0a5868265so70011825ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045289; cv=none;
        d=google.com; s=arc-20260327;
        b=sCJ7qQVYD8Hx3aY9I/A4tNy3axJRW7eRz1aMEWEFmh45XhWVzRQYgiqQ0alDtfGnW9
         Uo8cGylT0mmOLUXnW5PS59tiRP1CUjrTZoL5wVYvQKw0cbV4N52jkeFUVftvbJAx1gu5
         ZOoEMabFLWJsruYsJKLKvjF4R/mq+z/TQ4CcR1G4AJ5veYgLIlcH7rfnI2s9MPPpXcGu
         mfQPuOM1KUtY5G939w21mW6KvAwRO1zA4Y9wtcVPmJMe2HMQgQUHHWGhThZgEsulh+aQ
         X4gW/Ok5arI7Dkn0V3EgBBvuLSUSiR5EHXWOiWj2cj/74OLSHdFWWCGKD1hvNKeaIo6O
         rZ+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        fh=w7D2pBUC3ybo/PzgsHoCs3LhSc7jKYmJx0HBGgxoDIM=;
        b=oasXUVdBfOUeJJ4+og0l9edQIh+2T0HIIhrOyLjsgbNxE9jjTyazEVNAoAC+6+spI+
         wFS3+ATwSaKSlmwscIDbhf5zokzDL+AM/xzYoS+N4Adpa164dh555kR2eM7DuzdByi07
         pVwH6YqTcY+huwo0YEumfJvJxMzSMXXUSYF/OdqO8NmgqZWq++HEtrksCMuCGNHdUVT9
         WGEakE7PntJE3lqBhLqTF3we0IBj+enWvQFuc9BTurFYB+nuoY3juxaCdAp+t2rjdCPi
         Ryq2WHI6LWXJRbw4iuCYO4vIpbfeBnMjGV9bGQJDR+QArAdPrBY2PCZztN22pFcM+C2o
         We2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045289; x=1796650089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=JR+uSJDRsAi2ADuik60yuGLyFEpRM7sGaMjbGRrZHYsTbGZq04yNL2yUjahJfu68RQ
         xxzCxupz3CgFKoN7wpREG3HXy9cvLOK/CIIquZz3K6qLJpV2L3psCS2L0T5/hOlZzvw8
         rHoYCDqlBD3YL4xHf0JEhyOc/VLzq7RwkeCd0pUecnKVESMin9POfpOaeUVrF914qI5u
         K4+RKqA0p4WrBNmAHBqykTinU81UeXGiAeKXpwpMJnQEfcjSGj0CoDVf7qdxbt1T8hKw
         Zeu6ASQK4wk/YW3H/0ZWGFuO73roMjoY9M5FsOssXvK14s9JJziVL4nJJ679BDHm2Dg3
         U06g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045289; x=1796650089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=pGD1p0zmuSK1ie+ajh7GkR5J2KJ2uD1wsnwc1KDRnSOXS5j1kufUwHaSrSzr3MCDLh
         JmoiX5a6j2TfQFcdXNUfHFidOGooyqDeYJE0m2iH0l4Gz9CEp4mhwZjMp5AiemVdQ7Hp
         NA5I4+aSSRaMesKXMxTQbyM+krA5GmgItllCOnM0YUD+2/MFkvPp/eK2nRkScH5lK8Lg
         y/3VPN5YUAbKcxAgWrEWuedSFHOVcJUnSU2gaEMV07foIwmFmNIqAK0qKYPgI8DwQ3AZ
         ZHJrKX2lrBI92FAkMhr176MUZKrcihz9ePT3VgZYrDhEJPOi4MbefC9/T1OpsyMdbO+k
         dOjA==
X-Forwarded-Encrypted: i=1; AL+hErFUILDFe9iZceg5JTpYc+LG0vk7t6loZiHdweJmKS8PHp3+/43bAXM3olHHaegVwI2hjmyikhjJTWjRSmC2@vger.kernel.org
X-Gm-Message-State: APuU4Z+LZrm+lm8Eco0xQ/byCpdAdY4DD6gSE9EirtKSQATTPGMbR40o
	gYONdr4nHtpP44SpOhrcS1m+QZq5ouWkGOL56YrN6+OIS4nNyMna1wqqj5h6andhttFtkyotkTK
	kIq8l9yt7n4p4Wpn4B1PGigbNCu/Hcd8JdV+EPyKaTilXp+35drR8E1zFOqObN56jlv08OwQGtA
	TH4tMvFyXyHE7aDzk2QBiXmBnkGu9sWhi3KE4EYbfOWys=
X-Gm-Gg: AZFdTZdcmQ43rpep8aqAULAI9swwqMGD/1EEvFckeaf6tfGsrX2K95psrLfEuOH9lmc
	Jk7i0jJWGpN4c5kNUw4AecIzWq0UU6OW0/XL3VkGYYsL8RnrXBsUBIAWEfzuvYATRpDDkCBc2UX
	MmrhlPo2dJzOtA7MHARtuJW/kHze7LlKO2rckq8qwkAjK1wHoUg5qWowOs8g==
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f03f1d85b1mr263322625ad.19.1796045289464;
        Mon, 30 Nov 2026 05:28:09 -0800 (PST)
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id
 d9443c01a7336-2f03f1d85b1mr263322305ad.19.1796045289019; Mon, 30 Nov 2026
 05:28:09 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:57 +0100
X-Gm-Features: Aa3M54rbjHRA3Zhv2lyZgZSAzQxWigl1IktSKQF1xsI6SrheioVnl0SoQXLCtt4
Message-ID: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: iomKYu-6E7pIcFhbwJMTNgqx2vO_eyym
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX1CDEGkdcnOou
 +irUmifqpzAKf03MzD6sA0EBDS2B+Yo3irorud1PYmb2psy6pq9a9Yi5wvBftL5m0TYm4laSzT7
 fwyCeRuK3DV2Dqc7gAsPBmmPUn6F4O0=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d79ea cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=gsPOF1JfWhTwtCD-0pQA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX32fTIiAycHnf
 qUs/v1hqIqDLSc6EUqUGrcVUDgWHJ8+9hKNYtpeRiZxDN8S8jPBzM+aND8BmYVrfAx7Ht5WGfif
 i+Tf693ib8+fv2Qw0BFkgPw2sLr2XOFFdRZsOWOrOpJ3YmDaaso6kCOrg+yRt3BtrlCsuvthGsg
 heO18caPjP1kmCEaXEfX2w2s1Ap09QwhNYLBV1UjKgTICGKzorMmjUvNQfeBdXrLQEivoxiTYih
 LthxOyEq5zQggxemCd5GUhTB61SfXDPlPs/ojjHVT6RpytqV6M3mQbFAKBl9Ef8a7/F1uanuWQA
 wV+7a77JWbfRD733pv9ECEsZO1sXrmYHvJFegAg0Zfix/Focv7B7n/2Rinf9rVTRWKo3//ptq6g
 ThYVbsaifCJiF2OnO49uZbDeqQUUb9D99OUIOqFhbIDX4e3hz0cn1Cs76vyO2Nhhj6SFAGuBwYO
 QShKgV5Xin7wODlSwlA==
X-Proofpoint-ORIG-GUID: iomKYu-6E7pIcFhbwJMTNgqx2vO_eyym
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 12, 2026 at 11:39=E2=80=AFPM Abhinaba Rakshit
<abhinaba.rakshit@oss.qualcomm.com> wrote:
>
> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Eng=
ine)
> using the OPP framework. During ICE device probe, the driver now attempts=
 to
> parse an optional OPP table from the ICE-specific device tree node for
> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
> and is invoked by UFS host controller driver in response to clock scaling
> requests, ensuring coordination between ICE and host controller.

Okay, so I had a closer look at this and I think a better way forward
is to start by adding support for runtime PM for ICE. Then we can add
OPP support for ICE on top.

To implement runtime PM support for ICE, I suggest during the probe of
the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
hook up a device link from the consumer (sdhci-msm) to the supplier
(ice). In this way, there is no need for the explicit calls to
qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
will be handled through the runtime PM core.

I believe I raised a concern at v12 as well, that the $subject series
are not releasing the OPP vote for ICE beyond probing of sdhci-msm.
The OPP vote is kept forever, which I assume is not really the intent.

By adding the runtime PM support for ICE, it enables the PM domain
(genpd) to manage the save/restore of the OPP votes at runtime
suspend/resume, see genpd_drop|restore_performance_state().

>
> For MMC controllers that do not support clock scaling, the ICE clock freq=
uency
> is kept aligned with the MMC controller=E2=80=99s clock rate (TURBO) to e=
nsure
> consistent operation.
>
> Dynamic clock scaling based on OPP tables enables better power-performanc=
e
> trade-offs. By adjusting ICE clock frequencies according to workload and =
power
> constraints, the system can achieve higher throughput when needed and
> reduce power consumption during idle or low-load conditions.
>
> The OPP table remains optional, absence of the table will not cause
> probe failure. However, in the absence of an OPP table, ICE clocks will
> remain at their default rates, which may limit performance under
> high-load scenarios or prevent performance optimizations during idle peri=
ods.
>

[...]

Kind regards
Uffe
