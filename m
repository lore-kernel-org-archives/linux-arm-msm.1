Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042306;
	b=WFfHLj+478qpW/PxmYFce5Kk8/oxDn2wHzNf2a3G9+XB4dUQYWn5dTSshtkremK1rnMQ
	 SvzQXeUHv0DRCSFNI0TPff0aCySH7mwAfIdtn85JMozHg2KgiDuN4Wt/r+SMrwnC240vY
	 MA7C4vW/9QIJ8JC7afW3e8e9vTbb7WqO1lcoD1gyosTaZOCJCYTOzU5uzoaQ899rzu3GA
	 x3lXvGQaK0iQeDJcpubdsNdyRinbJu4YoKQ2PGXM8zCN2G6Udh1pmu2+PQ0Q2w4wNsWrV
	 uqx2NQ9nZawX7iZ41fyfg8E8F0qibzx1w6tJIpnStZ9PyG0oTiRWGOn4KuYQFSR8Rvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
	b=qYvmqYaOb1JH8T2CWhGrRHVS5y5hHLm3AMYBpE2c+Jba0ig5I8x6h9rh0+MbE4XqrZ5E
	 jCkTavxtvJ4ueAfGklA+DGFJx52HUstWPgEw9nBX4u1BIOIeGhE3jg8BZDR29Yhad4hYi
	 AR4ZT3rmMvmHNErvw1VN98k1gOlISLc97oo2jzEVMfz9y/Qs59ERkNYDfgRUnhZlXf6ZN
	 XAnFTQRwFth4ySSpV3RsMpmtOBrl/RPYjKjeb//kjTAwNYBAH7oH07XsZNS6grKWyi5l0
	 Ih0E6xQqTkbrkK03GM5V0Xb4Lv1id8w+A7iZE6G7T2e619lSrIiezktiK+8ggvheM2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pXFq0I3/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdW4GTbx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE6B606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE6B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFq0I3/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdW4GTbx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uvne2375820
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=; b=pXFq0I3/yoEsW8ZU
	yvJIsFLyvMbnhWtD/iHSm3l+vWiN5w5vjpOKV8h8fTgmwepRMKvbr0AUiAT4Hr88
	kINfOugZ8OydxBaz6r7/Om3iKDxGAaIXaSNURnCnSzAwG5B1sClEel382/M/DDS/
	e1R6MI43st3ubZR8hDEQxFsyU7wLLR7L4/YNQ1QmbnMXrMVFN6m+9TSRns0I050p
	x6o/k57mCdsjxd/A/3al4wQsk00BSIdaFAjKx4zs6h3cDnLFrUqDLtp0pyDy8RSr
	pmggksHUfqh0RVDzEEzJ9MqexEgopSw0b/S7/UksauCUqwFBgjH1PSKzswZ3nDbR
	ZdSrnQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rshw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so1053116885a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:38:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042304; cv=none;
        d=google.com; s=arc-20260327;
        b=rk+dOB915sKTJoJWHxXb/IrB8vAbEuEz/Gh4R7qYj4SaquXvXT4vakqTdIsFu4GsEH
         hiSu+iYVPmryftSZiGk4ph96kVtIHYtlS27BPHvCQMzFbTl/+cPPbkBMv4ZJLTTeFCCO
         xFGwH0eLB28KKE6h1pKvCrqUR0KgtcrtynvaAPKi/vDmIAjZNf1fgR6pqyKwn6JjifLf
         hSuNiY/+8qh6RtSyj+H1JjYq9iIQ0+glx/R+sdewZRmVs7fc/UchBpFfuS5L7pYhxeeQ
         EKZuB2XL/cWxJKlXxdUZooqryQbkg7gUFePMehPWvL8h/pdjviJmt5SPM2Z1OFleDWGa
         nsOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        fh=AbDpYKlimAK74MSBmY1472rRNgl9/FTJhXOCU9LXw8s=;
        b=JMO5q+0Jor12L4NyEG97hUydvwGbCzJ8mfqHrg8cq8QHKZSayz+MURDFh6nyMfnOLl
         LcwyUQgWO+oeaFFRYbFAGUd+4sV/O8a1LHcS6KNQLbKFGSJty4K9wWMwnsH98tXa3RUq
         6ZQE14wJsB0PHOVugivIPHDEJonKBWdQj7mICo8sfiEJtiVR/CmULq0Rvzv7BquOL8q1
         nKibqAbfE9tuyvgwkAPIGLZw08fGAAm/6gLMcWFN1M/TKahfXNuAn3+fbFBMvOLjMouZ
         leeTbM9yL5oM1R5XMPgoTRxvvOT+D02xBzvvxKAHUMQSC7ojrqznuhw0CAgpi8ZDhX5l
         Nsjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042304; x=1796647104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        b=jdW4GTbx4ETsVBFNjmWpqOPtOAhVSLFasRd9NC77QdTs1xKELbg9tKyj2jSUkYxKLJ
         9QO3QtTFtOV7Lp3MJZgoML/64Ljj2WgllhdZBlM5KdU6xMjpaPd9s0kcVADWn+zL1MGd
         jRnYiLo+2FFkd1aHy4HSuc8+2N5fVMafQWVkAugScgdQMheFpgFjrgswRwcorBQrwVfS
         n1YcYD9IgcJYw8zVVejzdrgJ95xBDDO0MB0wIy0rqs7HeCh+YDTYCYmryGmvOCEwNQQU
         URNu1HDTJCI2jRpAeaww5qTrnds8LF5akXMzqy3n4FIzHjI48iz2m47AmB9O/Q0IxAKK
         PEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042304; x=1796647104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        b=k0to1R/J4+wbXO0oRpHBw5rwqXtjpaCFuXO4TvFcMKCujdLLSGhIv/T+6QEoKy6KC7
         ocJlT6eRYhQSPUNvuXZGHPW/JLOpgICJbN9PrWqk6KHmQrHKgnl8bB3L1LFyTiqXX1r/
         aYfvK0U4SoIwP62IcHMSEVk7Zsgs4sM5d8cH1ssOGLmOiPnCKWLnt7MF9KLgDB7UImBF
         SsHH7y+/Lvm0niC3qI9Wy4B4aG0RE/nQ2JY4t8ogi1f2h96CynXR3UyAJDEuuMp0Bup3
         KHrRobw2MRa7hZbPIVHzD5bp23KoAj9+U0hWfC9q2tjUOs9eHg7jrHp6QFLNQ8M2o3b7
         KjPg==
X-Forwarded-Encrypted: i=1; AL+hErGAvLUBTvrIXikoEQRt+08890STeEAVxEedAl8F6LTotgXQWShY+xO2kSpjjsr5ApPLYFA/FmXNy/Ct6Lcf@vger.kernel.org
X-Gm-Message-State: APuU4Z/iw+AHkNI62iOh8lpnW4AmotVT+/H7fzIXDbyi+O/T5WbiLA4t
	+eHsyNDAHmd1/VQj/Fh1AdlKsc05pL1yA5EmGlq/6lN7SXuEJTH36CaEy1ImalHfG0LG3Ozfe1c
	3TkEKRYKPsfnT91pMAP/P2h4R6O4qANN+g259CiG13w2jsCTnO53ck8raLGCrI41C3o5Jv0s/XK
	XbkAerp5o///Ndzym20+mv1XS46XUyw3ryM5RdT+nc+2OofTiGblnhVbUd
X-Gm-Gg: AZFdTZf3JvwpQiCANjD2J/F8jQMy9G8XQNUr2lUlMzZWgGZmuWGFw9y4OYB9ypZs5Mg
	d8WE4Pg/zSrllZmBUFFrfkGyqjs5PcQdspLFgFxs+r1sUJ9bFIGVOTd3Wg33wE3a7+kRQGRbtsB
	UFUIlVW/RzMTmgLTW+uPPxibismJAmhqtSq34zrw0BezAfi9QzaVFgKkG58jGXYqZ0HDsRB/AFT
	/v8jANWMHeiL5CxXppyOxOc7nAlKyN4oKzx8m+Az41ews7z1mSpw6fIoXxFqvvpNOH84zmC0jFH
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id af79cd13be357-949ea91b849mr3488052985a.50.1796042303679;
        Mon, 30 Nov 2026 04:38:23 -0800 (PST)
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id
 af79cd13be357-949ea91b849mr3488050085a.50.1796042303190; Mon, 30 Nov 2026
 04:38:23 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com> <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
In-Reply-To: <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:38:11 +0100
X-Gm-Features: Aa3M54pXS_I7wQRk5jmgoOfaRd6_-0xR5uGF3d_slN8IPt_5B5j8iBiK5fWqAus
Message-ID: <CAFEp6-142NTaW1u6tP8db+Vg2NaHxRAj0db4ANS9wq4KFJJkDA@mail.gmail.com>
Subject: Re: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: PeEHx9273Ymmd_IH7hVxi2Ah-hVPQPoD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX3+1nf7cEi4Ay
 NORi+M9iZ05o4enlmlyclP6q7sMtVB4HSGooNirsY3wu7xtVTnckFL334W0PcKvBENjMDAVkGkO
 E9N62s1KgFdqGx037hR/ckpyI1F6n2o=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6e41 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=uQR5PUt6VmvdMYCnmtwA:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX+HgK6F0n7Qmg
 HzqoJP1xcmmWe8N4djW4zJD9V8Tn3utbBvKaYYchJL4eWmBZzFGnYVkF6oo6cRQBVjH+fTSF/Zt
 UV8VWHJdJFgMoHRNYK5pSngw/ZNwNyhJTMEb95K1G5eH/GMv8m+AAjfTuBjK7arJGUYdqnpkKzG
 lFJc3WJBguPoUgAuIEfqzXZqpWWrbyVh6aVF3pwNXpcozdfQ9mdpjKxf5VYAckZJHpWq4lCXHXR
 fLZL6zhOG3TqHqXk6+ygZ6KpHU0xGeE6SK9nCy3MrvIdzmjQqbuJ4W+dYKDvKHCzNaw5N2bsXur
 ThCBBi1O+J7A49ScO4NZi1vTa0jPCODMe+V69pLyYMcEk5/1osxJspBOSXcB5YZIosnP2a7nfe2
 5xbhmEDAWgYWCU4hQB/9/QN5V+Iq7QqOgQWMZrX0j3JWDUnY0+E+kHvU6JiVOeW3l3oke02y7fb
 zV9jTDJsSSpJHqc8AvQ==
X-Proofpoint-ORIG-GUID: PeEHx9273Ymmd_IH7hVxi2Ah-hVPQPoD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On Mon, Nov 30, 2026 at 12:51=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:36 AM, Loic Poulain wrote:
> > Improves the Qualcomm CCI I2C driver read/write in different ways:
> >
> > - Capabilities (queue sizes, max transfer lengths, supported I2C mode)
> >   are currently hardcoded per DT compatible string in a handful of
> >   cci_data instances. Replace the static per-compatible structs with a
> >   single version-sorted capability catalog resolved at runtime from
> >   CCI_HW_VERSION.
>
> Sashiko complains this patchset fails to apply (couldn't find base-commit
> and didn't apply on Andi's tree nor on next/master).

Ah, I moved a few patches out of this series in the local base commit,
but this should not cause any patch application issues.
The series should apply cleanly on Andy's i2c/i2c-next branch (52ef84e575b0=
).

Regards,
Loic
