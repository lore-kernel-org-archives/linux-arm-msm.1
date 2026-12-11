Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797012333;
	b=ZC8+XCmH1Z6KNBmnXhG8PUzZbDQrqI5XdaCnPzqJGbHJ5NdbOADwX/Y8JiipA7fQF0kS
	 6zDfJM4/XXPa1+jZUHPq2qAb406t0aMyyghucRwmAzOA9MqnXV2Xxdaj+LDgzlytoNXY3
	 ql7k63oWxgwNVO89pjqeNyyC8SGeB2UGMEhHT0xB6/eRkOEhlMBANpnHNmVdxu9OjsfQK
	 IO70DYYNmWVpOUa0/A7OfzWX0ynZfvneL/mrUQXO7COvkirhUFPlYWIS8NqmexJSZusxf
	 WVhIxl2pfo+AjSceWZWkoRdWFcwPArxlmqxPg4L1sw5zwBkOLrlFgVAvPOz6rfO8opw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
	b=My6mb3VetgFf748S3c3bG8quUrbEM8swx0VulW5n0bGLvz6JGCJOdj+DMaM12N5DLOM4
	 uahqWV8JQCaT9xhNl+DMTc6mgAC7ihmxPvQ5L5nfweYLttUAcd+o7njsOf9vOG1wbnAtv
	 Dy73iTP3or5VThDItIpmez+3akqn5qAqzGS8C8C1EeqV06rz5YM/cSDUaLQJlfyT12qh/
	 9qWBlXim5F6y3g5lBTqBL5P/K33ZgrdnSW9cRLG5gtYM56jc3rlRCwInZ1B4dFE0UyifN
	 xuTul1z0Z+utGhc4ggVWbY5w5f2hKbUNN+eMn/2N77Bmd9ppIPMvJpIH9anlYFNlykA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSUi2C9J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AD+3fSGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DEB606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DEB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSUi2C9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AD+3fSGT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuj8G1174492
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=; b=cS
	Ui2C9Jono3dvHMj7Xquweta9/BF0ecQwm+AXpzqgZJ8xdWQUp2UqrJ68/JJnPoFl
	4DMK8UoLvcmKGSXii9tNbhXN8erP4CovDXiUFFn+gpKh/Wj791mYRB8/Xj1jlsZe
	5pBMQ//7uK7Ppu15/aqj8BP9AnqAkXkrzt2cf71okIp3ykpDoDwzssmGcY00DpZd
	IVFjzzWDr3TLCeDqDLNN8Ca40Zp1Tbnx/NUiRzv3dcfvIJsdMbV03tAVsWaA/DqB
	3SKLD8xgLpCXERPWnrMBxnFH6w1n7fWPZvEJqflZ44OutQpAcI19ZpfP8CDJjgYQ
	2Oob0uUR8XXjYs+sh+Bg==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92p3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 18:05:31 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad1fd4f2eso1140727eaf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:05:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012330; cv=none;
        d=google.com; s=arc-20260327;
        b=QY12J0VWVJdrCWW8d63HBQ4RQTXvtHDIe5HiN6qjzr2DT3mW3QENCIsx48Trom2d65
         uRnDmiosORwimztVGM0ty14ov6kL1CqRfq0XM6tP4r8LZF2/sBNykEspiLGvWfkAtKXp
         vzvPmVlMg6PffX3jma+pYEkdt36S9ZXnJ8Uci6vYDzuXezhgcsW3X9y+SDJeohT7JXeY
         AAb/j5nP3pU2HClptIsyP836zhnOCHG2kPUj87P0DXk8m6yVHRHIEnLzFzOF3yIqN1E9
         hpRX3QJzRjQ9U6lQ9oRpS7Qg9E6S1/pcBTgbn4C3VccclUnxOIABAR4GRKZOFFK8a9X5
         CzuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
        fh=TDC8wHx+2Ir2a0AIEAqH6wPgqTu8ZqZKBNicAoBzK/k=;
        b=MECKJ8F5TehFVQWooN66ycZJAuhYhqhEXV+oSw1vIp9FvFX90H9sw2DsdQheuQit5h
         PN8ZUgSNnLvpR91MrdCHew6HgxQJ8pxNxXS1TVU2K43Tz76mc5sGY2EQa0CCiOhHhACI
         SWEUb4p77kp8wAe1ZpY/mDmzf8BJhX2bRNwuzt0D+/42eRclHKrtQHGpGV6Ka2erClZx
         wfQdJB12wULAtWFYFukzWqLbkFtPOQLUYOsF0BPBO6MK+lggAQGCfNYao3/lCZ0sJWCi
         E8zvTcB4XRiuB70WBrZ1wdODiodn0ond8/7hF3B2UHROeBIDd9ZlUkONJ1YrL4xl0aE1
         pdLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797012330; x=1797617130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
        b=AD+3fSGTiuQGX4Xl3WCMJirpAukzehEydruwPUEUPwW3joc+OpTfAzv2CbLAg4r+01
         flC64hOudqjmRWUUScQ2eIpfbaw8WekC0oNkYWP5MM9CyCPi57bqPoJzuFDiroeqAZxp
         FeiV8hQw9AgIBBY3T8jZ3a18ENxRs8wZFZZPQT+DIWCEi8Ap/7zzQDYPVupH4q2pTO2W
         yAshzlq47B2CingV4AuKIWxrPC+kTw5+V6yc0lVx7PipvUQaRr2lEmrpP+oHEgr/C/Tg
         W2kIoXpTry7tyCqE6JfOky2adJrsjhmcNcsXl63xpSCGTQc0HboIiC9FFlq51MbqBOHU
         duYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012330; x=1797617130;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pfTXmzi8hcgYYV2j1Cu0VcPZtg+oh5yq/QQJ8SsTQTk=;
        b=BQzROk+M66wtvnlw/k0uaqdHg9Z6PcjyPqQMv34mvsNLdOCzKAwpbH6z0Zh8+cU5jL
         wepcDT8/yPGVBlfpsOOCZYaE526mDRHWr0oAFynSEWCyZzs387r3L1jkZ1VHRQ44rFYk
         V82MIZUFWFtrs8MTuFFfxAX01XQevE9MjodGaC5EiN7Hvm/gAq1M8LupMy7bDLR0jGMA
         1wBRAo5BbW4uHeEhTlSTt4cJuTMLVyuzfh9le+rvK8H48MXJjQ+BaPGoBcacfL2KL3f8
         wCjjHmvEQS1p4JRNGonr1DqnV5Pcwr1ieCh6Sp+tJtO3v4u5xqVrZj6+6h0BtpY0QwbS
         JPtQ==
X-Forwarded-Encrypted: i=1; AL+hErF3GnpVFG+SdJZB5YMQT3tWnDgROoYFDjSkS6PoExo5lJkF7ANSUGX4y/HjNUCtq6KD3zEBxKubYhewjfV0@vger.kernel.org
X-Gm-Message-State: APuU4Z8kv2hNqf5TlPs+5jrEOMKl/mNAxhHooES/dOY/e8lc7Zw8ZiyO
	vahof6MKgNw1jXV8JONASR5eO4qum+kyul3sqgWae67VldKnXp+lumegB4jhOkYnwC04gYCD5HW
	Vvvr1TWFFqxpkF4GH6SztmRFS2KASmLlQvPW1NLqxir5mTd1RqcxAEKMLMoQRMqRUcj9cOjeWi0
	1OHOBxroDlKnIggcRe77xrlfJ7JZot6Rp/VjjSWvM7S0g=
X-Gm-Gg: AZFdTZfPDiZXWeN7Dsf+6URUbiZrqEJjKJw4K1519e8cPILbaER8YnACIHBVIgsUBr6
	f2GICqOaTs//3iGfB9TOJ/+rCSfJR33m9RUxX2fGchbSdp+pwFBuTdT0nZfAHsgaeRnkWvd8xEp
	wdmMbfRc/bcg8baG77Q9LoCiXWlLbGjccKEX7xEBGWuz3HPo4ibQhF2vQyKtxpuBIuKgnWdQXnA
	YaqwYFKigJQ1Hm4nAkUQg==
X-Received: by 2002:a05:6820:1f11:b0:708:c97f:5541 with SMTP id 006d021491bc7-71c4cf2ca45mr2910615eaf.37.1797012330029;
        Fri, 11 Dec 2026 10:05:30 -0800 (PST)
X-Received: by 2002:a05:6820:1f11:b0:708:c97f:5541 with SMTP id
 006d021491bc7-71c4cf2ca45mr2910572eaf.37.1797012329561; Fri, 11 Dec 2026
 10:05:29 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com> <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
In-Reply-To: <20261106-ubwc-format-docs-v2-5-82949f88f030@oss.qualcomm.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:05:18 -0800
X-Gm-Features: Aa3M54q9lSmbUxxNBntioSwOJhA7xOMYuHwTzdJnPi_d7B9-ftKlWRxR4dngLqs
Message-ID: <CACSVV032apuRvawudR1ZhPPhHYH9Pkur0JHruN3rVcRBD9A_qw@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] drm/fourcc: describe the Qualcomm UBWC layout
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        "Bryan O'Donoghue" <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, Jordan Crouse <jordan@cosmicpenguin.net>,
        linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Tupili Krishna Gowtham Reddy <tupilikr@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX+hR8QkNI6ZWm
 RxTRqMXcr/64Rw+nJKbhLubIqiWpNL1mn4brTxgMXZNxWfXzj4qVp4Tcxze+pycSWRsM34DdzgS
 2qtjKV7vZlZBDzeyH80yh5wHWgKFCiU=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c3b6b cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=8gS9gtLOVaDHrmEqHEYA:9
 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-GUID: ClFzOEfN9z8BESs2axipH6JTkixWtpJW
X-Proofpoint-ORIG-GUID: ClFzOEfN9z8BESs2axipH6JTkixWtpJW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX8MSr0yfOCnGX
 ldBl/aulv7yvjBswLiWV+vjqmCQqMTbxZu7QN45+vTV5fGzf3idow2S0yKwhP2fvWlsJg2EbHqY
 rL5v0ZQ12nOemdwSZP0cqQyydElSDvFMF2+alwA5Zv1MEyjGwfnN0SyVNWmHgojJuwiDO/Xp8Y6
 iJ4W6WyriMXmxVDMQmWHccTerL3x0XWeZcwVRIoO+Au+b+07WizILBa8BWnM5yWH5FYK5hTe0M7
 9DoRQEL185mABgs1kk4FR+KgQRHkymHx20I1hxFLBCZdy63gymSjfdhma98b33srI7Ik6iKsThC
 Oj4tq3NyUr4clGB9mK+fcu+wOvEayXhGkzLvsD33pQ/zC74wbvBy+rAh9cjsAsampToKYPdt0M9
 jZi2cOcUN7Z8IC8NRpQAp/BsUW/luvkV6u9XsUZkd+YcDxk2KW/anykz+8F8q5/5pn+eqmdYxUq
 M0+qtDMSN1tnuEmGH/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110071

On Fri, Nov 6, 2026 at 5:44=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> The DRM_FORMAT_MOD_QCOM_COMPRESSED description talks about macrotiles
> but does not say where the metadata is, what the pitch refers to or how
> large the planes are. The msm driver derives all of that from the width
> and the height, and the GPU drivers and video decoders allocate buffers
> to match, so the layout is uAPI whether it is written down or not.
>
> Document it for the formats the display controller supports: the
> metadata before the data in each plane, the tile sizes and alignments,
> and the CbCr plane following the Y plane in the first buffer. The
> display controller has always fetched it from there, ignoring
> offsets[1] and pitches[1], and existing userspace depends on it: turnip
> reports offset 0 for both planes. V4L2_PIX_FMT_QC08C and
> V4L2_PIX_FMT_QC10C are the same layouts for NV12 and P030.
>
> The layout is stricter than the display controller or the camera need,
> as they can address the metadata and the data of each plane separately,
> but other users depend on it. The video firmware takes a single address
> per frame and places all four sections itself, and the Adreno texture
> descriptor for multi-planar YUV has only one address per plane, finding
> the data after the metadata. Buffers shared with these devices have
> to follow it.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  include/uapi/drm/drm_fourcc.h | 64 +++++++++++++++++++++++++++++++++++++=
+-----
>  1 file changed, 57 insertions(+), 7 deletions(-)
>
> diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.=
h
> index 0bb049f91524..2c9f56df64c0 100644
> --- a/include/uapi/drm/drm_fourcc.h
> +++ b/include/uapi/drm/drm_fourcc.h
> @@ -820,13 +820,63 @@ extern "C" {
>  /*
>   * Qualcomm Compressed Format
>   *
> - * Refers to a compressed variant of the base format that is compressed.
> - * Implementation may be platform and base-format specific.
> - *
> - * Each macrotile consists of m x n (mostly 4 x 4) tiles.
> - * Pixel data pitch/stride is aligned with macrotile width.
> - * Pixel data height is aligned with macrotile height.
> - * Entire pixel data buffer is aligned with 4k(bytes).
> + * Universal Bandwidth Compression (UBWC), a lossless compression used b=
y the
> + * GPU, display controller, video accelerators and camera. The compresse=
d
> + * contents depend on the UBWC version and memory configuration of the
> + * platform and are only meant to be accessed by the hardware. The layou=
t of
> + * the buffer depends only on the format and the size.
> + *
> + * Each plane consists of a metadata section followed by a data section,=
 and
> + * the planes follow each other, all in the buffer referenced by handles=
[0],
> + * starting at offsets[0]. Each section starts on a 4096-byte boundary a=
nd its
> + * size is rounded up to a multiple of 4096 bytes. The metadata holds on=
e byte
> + * for each tile of the data. pitches[0] is the stride of the first plan=
e's
> + * data and must match the value below; all other strides and offsets ar=
e
> + * computed from the width and height of the framebuffer.
> + *
> + * For a width x height framebuffer, with subsampled planes being
> + * DIV_ROUND_UP(width, 2) x DIV_ROUND_UP(height, 2) samples:
> + *
> + * RGB formats with 2 or 4 bytes per pixel (cpp), one plane:
> + *   data: pitch ALIGN(width * cpp, 256), ALIGN(height, 16) lines
> + *   metadata: 16x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 16), 6=
4),
> + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> + *
> + * DRM_FORMAT_NV12, two planes, Y then CbCr (V4L2_PIX_FMT_QC08C):
> + *   Y data: pitch ALIGN(width, 128), ALIGN(height, 32) lines
> + *   Y metadata: 32x8 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32),=
 64),
> + *   ALIGN(DIV_ROUND_UP(height, 8), 16) lines
> + *   CbCr data: pitch ALIGN(width, 128),
> + *   ALIGN(DIV_ROUND_UP(height, 2), 32) lines
> + *   CbCr metadata: 16x8 sample tiles,
> + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 8), 16) lines
> + *
> + * DRM_FORMAT_P010, two planes, Y then CbCr, 16 bits per sample:
> + *   Y data: pitch ALIGN(width * 2, 256), ALIGN(height, 16) lines
> + *   Y metadata: 32x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 32),=
 64),
> + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> + *   CbCr data: pitch ALIGN(width * 2, 256),
> + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> + *   CbCr metadata: 16x4 sample tiles,
> + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 16), 64),
> + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> + *
> + * DRM_FORMAT_P030, two planes, Y then CbCr (V4L2_PIX_FMT_QC10C):
> + *   Y data: pitch DIV_ROUND_UP(width, 192) * 256, ALIGN(height, 16) lin=
es
> + *   Y metadata: 48x4 pixel tiles, stride ALIGN(DIV_ROUND_UP(width, 48),=
 64),
> + *   ALIGN(DIV_ROUND_UP(height, 4), 16) lines
> + *   CbCr data: pitch DIV_ROUND_UP(width, 192) * 256,
> + *   ALIGN(DIV_ROUND_UP(height, 2), 16) lines
> + *   CbCr metadata: 24x4 sample tiles,
> + *   stride ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(width, 2), 24), 64),
> + *   ALIGN(DIV_ROUND_UP(DIV_ROUND_UP(height, 2), 4), 16) lines
> + *
> + * Two-plane images are allocated as a single buffer holding both planes=
,
> + * with the CbCr metadata following the Y data, so the CbCr plane starts=
 at
> + * offsets[0] + Y metadata size + Y data size. handles[1] must refer to =
the
> + * same buffer as handles[0]; offsets[1] and pitches[1] are ignored, use=
rspace
> + * should set them to the CbCr plane offset and the CbCr data stride.

On the GPU side we have one pointer per plane (so two pointers for
semi-planar, three for planar), but each pointer points to UBWC meta
data, followed by color data at an offset as described above.  So
maybe for the last para, wording like:

"For example, semi-planar images are allocated as a single buffer per
logical plane, with each buffer containing both metadata and pixel
data for that plane.  The pitches[n] is the pitch of the pixel data
for that plane, with the size and pitch of the metadata derived from
that.  For fully-planar (3 plane) images, the Cb and Cr planes must
have the same pitch."

BR,
-R

>   */
>  #define DRM_FORMAT_MOD_QCOM_COMPRESSED fourcc_mod_code(QCOM, 1)
>
>
> --
> 2.47.3
>
