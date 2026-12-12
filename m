Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117473;
	b=G0XhCFddCaamp0nNTT3Aa6WD9/UA3fOJr++KwSlBb9DDpoevW0fNcNipdn0D4zx0UWSB
	 h32emcD+uAgQI4SuhUe/Ec3yISAIO92L5oM/CEL2HRlaSD62Acfw0pNziWiGOepyweHZb
	 daWatjkZGP+taPQRaRPOzVXyGplhc8X/sNcJlRU6VDElSqsYVT6ITrNpzpHPIeFIbl1xQ
	 KAXAowuwet8icNncQV0pTh+nvvsfPISxJ3Gb0uYEHhZSNsTynGZ+KICQSuT3u81JMPNQ6
	 x3Q/42a6WHVvFwfVQzbOm37r/ARuyEWAyRJpv5vVn17BzO8WVvtjcqY95xHrr1ncK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117473;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
	b=jAbkLWtjToznY7qB4la2arkR9pWAM3zOxxQ8HVWMUQXUGRpSPpdtu6AMW1DUcVvEhgTd
	 owAljp++lDzshYBVV7mQ2ss0p0pAVF6cnUhv//wEtmXtRn6VMvyquv5DOFgQn9xjMXnaG
	 3b9f0X8glmzu/CWzPvscWicO6fchuIuCsMF+Y0Fuul15j/yu5ZyYONuh66eahd2bHhTxS
	 9ccLvTLmpd1TwaeN3x6QT+7j2Zbxve5EL5IoV5gWcRTnJDZxM6b62r817zMC4L7LDts15
	 6afduOmxtU1FIWxOjxaDwF+ikOJKiOJ4WnY1c1jL1ZsFrPI++fzP6QISG3AeoM3/D9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbux4Vae;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DF2606A33F
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DF2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DPL5Jyme;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbux4Vae
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaT984138289
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=; b=DPL5Jyme1Fn4LCk6
	dG6QvV+aYd0hFAqRw9lE9PXDKX4CYVn0A7HrmLigVxCgfxEL5Ug2+5YOGvHmrZpM
	3Pn5oXXbWhLa2k51rxX3xZEkPA16VK7AYiYXw+UDF3xN66qhE2YW5Prys1Yks/sq
	uC7ceK8SGh0WuGlXwr3UwoBVxRhFKUPNtpi6pW0r3yiSMuly5mDRdqWAaUvZGuzP
	WcQ7kSai8nobmEMSh9ENnar4n8YRJw1A5wbSGToiIOUjHiGNI9wdwFaJCH085G6N
	vElTZ/r2+zwtCKKTZH34/Z5ebkTChhLp9jRx2pKEjWmSTQU09cVnfgr6Fa9YRYFv
	jRKu8Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31ky4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:51 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eaf4e5730so4307511cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117470; x=1797722270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
        b=gbux4VaeXx0WZFEXXVsSl2OX9KZpcL34q1hkICGdrpe4huFA8yGhcJoMmiRjBJFM4Q
         370h6nMVgzmDTI5NASlE8OQOsKRw/ecZxfsR/OAYGgRNVKlINgdmbMEOwqChrgM0F0UF
         sroiuQFeSMKFBV6E3+jhwLteqYLeJV73xvdcCMSM6JeWivhR0rXYqmg0gIo2YFa3dKQ9
         YDcZevoemDd7O4ydy7KWVtR3+Oe6rHnvNeon9vRYL799tdS8nl5Yyc3bXENm2aTFTUyr
         IjuOKfLo/4VS6ePYIGzKjc/WNaPHEZ9WoApzU+h1Fs1an9pyc95G9ltSomF9EqnrKEFs
         bYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117470; x=1797722270;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81UWIyHdzoJB30+UJN/cr4UQ3QE8xa2k0M7+772/kRk=;
        b=q9KrQE0D2VWty7GMcI2DJyMvDouU0g3Is2OH+Db4b/wik4f0DnnRwKPLr76o76jRse
         9Hj5uppzNXqmdhkGJfz0yvFOgSFMtpYRPM8LOg6QF1tBfjcQB5hA0gZmKO0Y4Ar1nk9N
         53STjnt1r/tFXVaAL4cCKCyevjvZgTO0/ELQMbfnmxnZH/1SE9WIu86LVFzsXS93vrVE
         sZdc5t1pyjd8sDRZgkQjQUjsvwiAToy0RGSQtCBpWG9zpX1MRwlVIdUs21CFF+U+9BuF
         Q5UDLHTVSSMWaTJYFtXM5Fb+HdMEBm8w7fKoMtqOjYZuAaHdqTr7viziO+w0QfZXWO0V
         OJjA==
X-Forwarded-Encrypted: i=1; AL+hErGde7et4SxNOLjrK0ejtQGS9HP1vmP1/HteVgvUQPqpcxTDxY6gf2iOP8Fd7fdrdJl1TFztpsNSad+T1ewP@vger.kernel.org
X-Gm-Message-State: APuU4Z/6vKYjCMZ+gWJMfDtAehInfY229e7+P5JpHWgsz/MaRqaIGxQB
	bN9woULyVl1EdtgOoRyP8htn+W4YRFcsWZMLdhbFvuemsDfGuK/W6C+1D33rFvEh7CVPY9Qtg7S
	BmHd1Zi+lH0RyOk2Ao7sC+vUMHRA2Q2wicvuXcYuhR+nm110wVm2otSyUmyvOSPJ/yrp5
X-Gm-Gg: AZFdTZcjuI6JfQlK26yKhogvQu2izuZT4qXfrNguL9f0X2UX1UfhqC4amdNiUWAZszi
	kE0AlTsIWzuB45Og/3TfZ+xg06mDB+f2X2mnPEWtMIVvcL5X+mkXYYMuqVXya/B2B+PDbo/KppA
	Y3gT82cPGATgu9dGDKq3OLvzfsFeP1m2MZ3g4Fwo8uP2aEw9yU84mWhPiVBT6lX/g1mQBRohczG
	unAa0ysMssC3o3C2+Ojv9nD4V6vc62cDJ/IWgHWNYptsnyFsjH586CiNzi5u1O9JNMIBEjhZCrS
	q5sPy/LPhmSqCS4Ap9qXkWUqgPXUWf2x9uzebMQhRDyKVLT5y88cc7HDy2GPCOG5CCqzpBYWPpg
	9O/9Q6eRNZrUw5FpTPekCT9Mn+3f1qssStvaknHbSgzsZYap28uKNiOh/et6QSu3iwrU+WyMQZD
	Ktw3n/Z4Rr2YFf/CtoyDn23Sqs4uUgIQ+lrFyS098c6iOGNWEIvxn0GMzBoUEcXQ==
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id d75a77b69052e-55eab59aaadmr36938271cf.29.1797117470352;
        Sat, 12 Dec 2026 15:17:50 -0800 (PST)
X-Received: by 2002:ac8:5fc9:0:b0:55d:2d38:b08 with SMTP id d75a77b69052e-55eab59aaadmr36937891cf.29.1797117469896;
        Sat, 12 Dec 2026 15:17:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>, Ian Rogers <irogers@google.com>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
Date: Sun, 13 Dec 2026 01:17:30 +0200
Message-ID: <179711279311.3092400.3395876463746444886.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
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
X-Proofpoint-GUID: c8tbizI7_7zVgXhueEUtEYSl8ytAcVW1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxL2mSZuzdCnN
 gvhUjTETANqcN1kC0wdcqJcJDbaP0zTygCSGEAG0h42XNZK8DfHpWw0+aWwgUYiupyB/JraiFnQ
 vBlFvUnJCNkWGpknzDXebs2dMeaFW/nVTh5l6e17cQg9RCfY8rzJ+LTOXN/q6r+h5Q4sgaDO385
 Arw0Lho0S8yBeIpPqBKhmICsh8ngbC3WFEjA8ykFe+fLf+wEfw/DuvG5yuiqwz1zWoU2uWm5DK+
 5pN5gQzh9KtMmXs7Useyz+Bnnc38IFGQBTpBAjuYmjHoNvMnX/kxLtSvhnUHCUvmHOoBYbL2Zcu
 aKNBaUB7DbVpOLCOlm9U8sXkzr2ZMA/Vn4xaOfYCAid+AeejDzr13clXLomiuSXj956ZxqzTXxv
 tb7WkNnYElLqsltbn0EGI6fTaxBN8sQ4MTlX6FBcSSwghPgzl0Nw6PluoDGYqGWKE3/A23d4faw
 hSm43IBab3oNLefQsvA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd61f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=5VMRfbxfa0H7OFmhf6oA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/8D/NPo1MWMw
 FB+WsJ52Zhmj8HWfYS8TET5/NlgYX7r461V+kzJ8h+obiohZGY8EwpkErGyLhXbxb0a2LMt06Xb
 CAYI7Wb48x0crKcN+EB6PKf+fD7DT10=
X-Proofpoint-ORIG-GUID: c8tbizI7_7zVgXhueEUtEYSl8ytAcVW1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Tue, 01 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
> 
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead eDP check
      https://gitlab.freedesktop.org/lumag/msm/-/commit/6535de6c31bc

Best regards,
-- 
With best wishes
Dmitry


