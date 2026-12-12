Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117460;
	b=4fHJCxSZf9/vjLq7zRETAzBYptLSLtjWtJr8E9B7OXcOHhgHq4U3xR3Tx2/eahSrxyMp
	 HBFcTddrlh0qXcXNMmZ+3cRIMWOCi1NFTs3SY3P0AU6B6ecBrIdNmJ+ebApk6KvBK6QLI
	 TUUnzlm2HE65TUgTtFVR+/ftU6zxj1mCwOn4d/XY/ZkrLYSI10f0KcR2cYzR1AbjXT9sO
	 7cUh0pHiPzGIDE5X1CY1ydh5KnIruCYl5+AIhfSzedZbq6hUYOVnA7c56ZymANbXnp4JK
	 MK8Y2ouJXZvli2uI/LKFAWaocKhqqzxU6iHkBnN4erjRpBuw4A1i3+Z116LAU2SFtSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
	b=qUmdxpjmtv+OqCzFHGRz8r2I0vVp/IhLYbhjwyAsNWIgkfmIu2X5tvDFBvU85tUIFFzG
	 mrTuUXSYy/S3nS0EYVjPIdITvi30h8CuHsI+WCBrQHI1FVcJOY8ThVpAvCmlsZb0qh+ud
	 zqqMNiNbJGWbrLS3cEpe7Dna9y7qSPZG9YEUvfFxx8yz8Raoc+YdxVhIwfJssVW+W1OIj
	 w1XOCsyCM6smUkt4IIB/9wTnbxajotquSzoqYcBcpcouM1j5nwEtPGSyh3UPP7+rif+Wd
	 3qIqkD5mObzSJE5LMw32co8CmXaXyRZQS24TCSG3tIkLNAjB5wVxAslIuN7oCjfkreQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6CwOtvX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217DB606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6CwOtvX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIap6Y3862740
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=; b=BflPAd9Om65/T06f
	tyMHIR8mjT7K59i0a2MZLDNBFEHPgCVvl8Y6QhPJaRJsd+RKaGCw+LsnaIxHe7PX
	6QfJME8w4JUL6Ch824wIqrzJcqfk0t7rYMqEVBDtShJKMeJ8bbCJQG5SrRcXI/KU
	4adyNf4SqBCpC895jBskNandsBw4IKBNqbSSyi4V1b9J9LgdRhZnQAfRVEBonU4Z
	VQd0BoNabkCzJI5qM+ezfqL8qWDctfBU77w3LyS2IMkNFeiJiuZI9QgkCcHnPVSa
	OgO27hW1nsn0wHV8J/dXJSmWjf7dJ3nSMcbS5A/qH+iQxTnDquyXj79Bc6p1+BFt
	+Qe/iw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso53896085a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117458; x=1797722258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
        b=J6CwOtvXIs/O7557oiRXhf/EnQy3Ba8GorVJlex1uF/ZS3oO8ubT3fZvTAQm4VR630
         hJaCiF8iuRIniZh5yW1Au13Gd072Xl2wq/Ec5IlrBvqv8A0QnzQc7tPLgSBZJ1M/T7fX
         sR9S6nCrH/0l2GN7qL4dBcuF+YWwFH3oFmUCtHEKtrkWoPQFSo7SPmu3DgcWQqinv3vk
         egaFeKbH59w6KIkRv8OhAheR9aWrbj0vlnzWc1zMKoX70Zuh90DCQeeywZAprlJgEhKZ
         FY0oQv4VNmxXqfr7B6dQPBHuYURMW8F8dLQ1ZyuIhlM10QJOaig0Znq/oAD6tDHjWg09
         u23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117458; x=1797722258;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
        b=qL4cwXwx3crMeTSx5i1MZBMuvyZqYxtGuq+fy7XZ3JH6bblOPMqnagrpuMAifaXqN0
         sCzH3xqQ58+ecvreBTBlarK8rsNIy6yaz4+PS6/YHgQNy0hI1uIdQIhqQdqA5mwSz+eI
         vssrrnt8yvSvFQ5wRbjKpO7+THwAvzrYVQcFpKsMuTllIGQtjU+Vo6PdBnBAYmAOWT8Y
         ZQkPj4DMPvDlpcor9TRLefjB15FBPfKPRgP6hLO8Kilnh5xdpGj0v3hI7VUajC5kYf3y
         IftdEO7Fnl/28D90zOV81DRCL3VBqBH/uSo3H15qddAHItYN3QaIfvcHgJ5T+UpxTog7
         mPmA==
X-Forwarded-Encrypted: i=1; AL+hErEyFjA2gmVcrwf6hZuic+D1Hr8FzY6yatZooa4jo85xzNVA+u2crsmpsRNV3NMb0B7uI5diQ5KfB+Z7P7W/@vger.kernel.org
X-Gm-Message-State: APuU4Z8d4E17eSwoMPVMRNgOBMx94AvW3K9rT6STx+d3pMcUkCb6y4Fo
	GQKRJE6u9uj7AcqRhIAmXkCmU6MP7BRyr+n+XbCKi8UXDc9rM1k9BlF2n13zriZ79w4hTgzwBoe
	5MeQIlPp3TkhRSlxxcqA8bFRW96PHyiT7rtDiXPB9hPJVzrHpIBpKrsOQKxD9q47fPm8w
X-Gm-Gg: AZFdTZcXii4R3fhpzPtuU7VtoqOOdVQT403XzvATXjUm4z9PyZ7envlmofP9OSt9AT+
	Bcvza2vVPRo/PJ5A3is7dvHjIsnTbJqDNA1Bh2v5eIQLG8+q60WrWmGan7fMRNx8pK00aECSk+g
	XKcWKA4YGNxtyi5VN1TOe0S9rT4tERw2pz7BjHcW4H5P5gFkSAnl2bt6B+tyQNG93YZ5zVyaRom
	CarFuJNNyqBHd7KbV7J9VoWp0wb/lIfVqnl7is+MfWls2j9IGQPwIYTR1uuZiTVpLHYbKkqfBjS
	2wPxttcpeL1fpRSy7+9V6bpfzyrAXk9ncM5ikc2s7R2h7qnZxXkT4nXG5tMhBWP5MVrU9KYww9c
	Bv+4YGFJkBKcRgPeGtGsD874DK/n6tlvRWwpxZzjz/vIWGRgVMLYMTCl/p9DJWXvvCkgg17gj6A
	1zAwHbReuh/O+Tyrx9ZhQIMP5leuLjR+tQKmXVF2EQOfs7ZtfJc37OgllnMBO1Mw==
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr611473885a.5.1797117458071;
        Sat, 12 Dec 2026 15:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr611472185a.5.1797117457673;
        Sat, 12 Dec 2026 15:17:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
        Burke Cates <burke.cates@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Sun, 13 Dec 2026 01:17:26 +0200
Message-ID: <179711279305.3092400.592821803679941005.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0w9NZ4/Sf2wl
 wzR57SJuhOQ02CPuG47FVAQYcCKTeqqqcxZZuataStdZtA9b87A90gvAaBOfGLzILcsDkC7nHT/
 A7tqeK4QtKz+KNFh/affI7CI+EbHoI4W9/5Rj7d4lT/9vtum4ROsf7dl6y9iWt7yIqw0mWgwC3g
 H/96HqsfEcUnw2M4wbc0pu9C2l/DYiJEpfKzFU6mKdTS7EGlDmK9PmNRkGdTpkJe7xZgmsH7hVu
 1BHyTe30xRPbhbRzb/jLTNzbj9g6zHmh3w3E6qIeEEwV2ch6bKdtVmDen1SrQ+jy70X9a9ZWiFn
 19Fs+YB6mrwERNIcPj8KkCpVOl1xxAXMV+R9TCdhKUezncCAnFaIFyk++rGdNQlNSj6WNSiMBS6
 BaF5bxrvwEMnna9SR9hsTSHB41GQvyyV2ZwLZ4893ay9A/HRl1idGRbgFBdqia9NfatBUARpnwq
 +GHSaGbW+LHKx91nj2g==
X-Proofpoint-ORIG-GUID: 7UpQQLYMDB5EFhN8Dw8Nynf8-TydkbtA
X-Proofpoint-GUID: 7UpQQLYMDB5EFhN8Dw8Nynf8-TydkbtA
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd612 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=M-c3rn-6vUrDj3x2vqEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX54lZErVXUBda
 DzgOLmopAh95ptMw1ztEqDhPIgj+WvC0/cyh6qj/8AlUhuU4kvGtJ2ueDQdh+Qzi2lyo9RFivu8
 3wmuBGk+eUOLKbyKNO2GzVyNKClT4e0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 03 Nov 2026 23:20:48 -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: skip the link teardown after a failed enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/190629f1cdcd

Best regards,
-- 
With best wishes
Dmitry


