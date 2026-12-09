Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822840;
	b=icDlMMYeDNjt67lrA5TpB/QleOhJrgFOkGpoSm45z1rNreCjdhG3HXFEsHmn31rxdH8p
	 z52KrAnNJTol/49Tn1UJ424TTQBX5jCJuZ59f52Iq98av/qWaMzEZkYuWNl1LAQspyk36
	 HDPKHFykZnI9KvE0fwSiea2svVyeYJjtR1OKUkR00XaiX4oZmJwVoNLLN1Dce9M6KEAQ8
	 x37coQkbPMkz/iPb8qGgS/DzKvUofS+zKnfjIsi5ZJPkR1SaKJmqRsK4RCwKq3wuQyDr+
	 FsaIUYjQRpp0ygRskJ3Z5oJIASxIyABzpq9MBJGnnEOyyUJbwk/nrI/KZmaIzaEWz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
	b=CCfZMeLinuiwZjqb5xH+cUwjEtPt4/MVw1lvTAsHOIkWJK9gvws3/45IAbBKw8YklRkE
	 Xi0wNKyZd8BzwadAmqkoWLDeSZTo6ZHdKKx1lYvxc+X3B09ETdb+KZXoC7SBarGmrUXN6
	 3Mga4/MCmvutZEhXT5leL1A6sZxBeJmgfCEvibByAcgMbTfplodQZlPwm2OyVOGm38jyL
	 1w6x6G7/bApk1uBlPKw1wAc6si4K/8Q8TSwi2f84qft5RNwrKYOLa8gZ/yOPKBaZ90IB4
	 5EVlrPCWJJsODvYbaHmmxbmlFcF15NUgijt0N19k7kv8SznY+R2rSlofQ8pJJF/3wdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7gNobUl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C011B606A334
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C011B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcsIl4MO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B7gNobUl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASvrK1101263
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:27:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=3ax9mn/ofTf58q39y3RkDNLG
	6KLQ7HcJYu0WopzqAB0=; b=mcsIl4MOM9h0kKWbXDCsyo640+9WnYSDq37zITJd
	lj5ScIB1SGAu9m6hmck3LMH7DzxdGdgPQHaPqFYR5JlbF03L02ruz0XKDPIH7rRk
	Z/8D/IkNJznkHgpxGGpft/+x9w0G0vEG3qNP0BXYa912UN1TGdorwgfoH1X0w5lQ
	+q/913lbVSJQB88y3UtggpHH9/ZgUOrsOO1WjsjRqeaDBOq9ArYKikAl2oOMlTzR
	JDzbdSLfLQnOzBYturgUuy3HW/iKDolMKaLNXfrG11Cb2Jiy3YUJ7vfmiamBka38
	z3hZvqcpE32MrQVn6whKWSHhDG6L0fUCq8PUhK9o0iMAgA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93ght-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:27:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3425098ae4bso2191609eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822837; x=1797427637; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=B7gNobUlWuol+n5d69t1knDjq+SBo/TxCdJEa6dqtG5rLOh3Rykw5J4C+lelNdx/aB
         bZj1oYVP9Ui4Y6fenUR2tYWQsOWz4j3Q4oM1JG7cMNYasdmiTCQlvOCsRVvoSP4THJoj
         WKUimivGMCEAZABE8vXCSRRnT5eqtXziMUoF0XwGi5NtJPQbZD78nrogm6u5jJmHy79X
         JgFjVjM7SfB14h2mWMO3koBDwuY5LXryZu9BVeyjvfKQg/+HOIqynpXvlRTeajN+cve6
         b0jnB9HEc7rjGffGsAcDbRBDFq8SswNpPv6eK4bF7B1Y7lgoP0p6pU/1K64mSMeJs95S
         6XBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822837; x=1797427637;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ax9mn/ofTf58q39y3RkDNLG6KLQ7HcJYu0WopzqAB0=;
        b=GthiLRnDFJJmBaM5Nl/5B25l1bbKCOtNykwBgp+ZwMg39xxmM0lKGSDBp5QoM/tyBX
         eGnDWAM8ZvFj/300q8+B0Ethxd2sJYr4W015oMJyJ/xxDwGIJUOpRi65pnSA7ekF+MnI
         ryIZpjopcmBVwDJjJ1VFhR/eYKjMBwq8E5pRH6hq2mf6GTIoL6cXugodcLA+Iqb0S9+O
         Tn7GpPl03ve9P6jcbYr/NTaCJRbe2SaIaWsXtc2py8bGkC/x7btpx03xkF9IIbwwmT4T
         KNLlv9zJLujA17XDZhdimtMhbfahH/eG0OSVUkQMwUPyCaMObglKwOGniGA5HOmv3wXJ
         37wg==
X-Forwarded-Encrypted: i=1; AL+hErEdm9atn7WgcAabG8Gbs/zTj+fkeDK0NNrHOKMLyfcnaVA01LugnoHsu4tcpZfuZOxDXGEKlZv9gBSksTnJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/AsoP/uTLXvgFH30JMTfD0Vb024P8N3uQgrV/aZv+gFLabSjg8
	cG4f8Re/eJOF2FQPj4LIj7G06p9R9N2a5HydsyqRQUGac2I2ZoKJ0xgAs+axctM6RYSDyagBCa9
	wBWNIz4XUNK9orVXl4kczbWlZJcsceQz6E3P9pbUfwdOxrL1SSWem8jRXNO+m/f4wHgoW
X-Gm-Gg: AZFdTZdo4QL4Z3xJBshPMvEUsRwAzk9r8d5vQtNsLw/wC1mKh6EuEf3QVQuOEMV+2Zn
	OgsB+OAc89ZlprFHc+yldfeSomxKJCL/LDcYxAeUmsAN0Fd//nbA6Aa8/GBtn7pFkrmoSFgf1vK
	SGaWrVwBMTFCVrdYw/Yvhe5EQHj2hp8CJSwIcEdyF+V5Oz3iBVpDU+ZCUkX/IWXB7Z4l3Avd7/H
	0i/yDV4bu2lAA/+/t6IJVOnIZgluWSO0ZfoAsOc+9kYMQtmIKWOn3VnWWBoMVMqX7QBLEVtqZtz
	3pgqZ7eOg2vDWEO4sERnMr9nI5+vaJ6iFxdB7hMoVyiac4tT3rAvuQSLsTRuTFLsd8wVJ4oZrgi
	J+o0zuTZnOdJUEnxnEsh8+u+I8QOv8GN2GQdTJwBEqIHb7BbOSrHenUlYS+IQg1T2/QIdM6Gd7u
	PG3FBb4VwtXXiZeA==
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947454c88.1.1796822837394;
        Wed, 09 Dec 2026 05:27:17 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b5fe712c12mr1947424c88.1.1796822836914;
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm9627645c88.3.2026.12.09.05.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:27:16 -0800 (PST)
Date: Wed, 9 Dec 2026 21:27:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Jani Nikula <jani.nikula@linux.intel.com>,
        Rodrigo Vivi <rodrigo.vivi@intel.com>,
        Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
        Tvrtko Ursulin <tursulin@ursulin.net>,
        Francesco Dolcini <francesco@dolcini.it>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Chaoyi Chen <chaoyi.chen@rock-chips.com>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org, intel-gfx@lists.freedesktop.org,
        intel-xe@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH v8 6/9] drm/msm/dp: don't take extra references on
 multiple plug events
Message-ID: <axlXKDfj34f_SNVp@QCOM-aGQu4IUr3Y>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
 <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261024-hpd-irq-events-v8-6-6ee949e7a384@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b195736 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JkxURQyaf2HWDfi6YhsA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXyYyBELRIfFBB
 hobzEUcgGq6iLPJHij/woGJ88w9pKx89Y4KGS1PG2M96bZmbyW6Q0HLlXFEUlJitVdmnCf2+294
 MIWulZGr6F+nvIzo61lIo8pv010yEkg3lXOxUYErzBkM6pjxwlDTiK/UaHGnRL33FI0t/BfCIyZ
 UaFTPlT7nrRPOIHTx/N9BaDY7+qnnH7JSSpJGMD89PYej4sf6mYKgwIHy7nlNjXtYWDu9XSbnVy
 VJNj6TSPXWeytViZ85Z0co6OnN4s3+oUf1dhN8TVvMz1RrV8sWKpWdYa3qkI4n023EqlocDHqK+
 4V/nxLUPPNCzii7/0/1P07tBQmRnjHXb7iQ09KHRYRnSRZirO1QgVa7/UeLNxicDLagx5p+q+sM
 /aQFJ4ku4dO17CI02tGhf7n0aOx+XuZXZB3+My6hFHu0rb2u4LY2KklzXhBoQwMcWI70N37rjUH
 peO5jOJrT0cjJDusJCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXwRwZOWhJ/xbZ
 SdZ0P3IsW/4lqWeqg7GAtUiaKOCsbxx8zYYk3QYEklch6JSzlaAACaMwMRE5JgFtuYGaU/E1hkD
 8KCpci0u+CppQhLLf43JJ0TH+BFe1Js=
X-Proofpoint-ORIG-GUID: 9iAIs0QMB3suA2Ms5ZiWKtepOzfh7O_t
X-Proofpoint-GUID: 9iAIs0QMB3suA2Ms5ZiWKtepOzfh7O_t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

On Sat, Oct 24, 2026 at 03:35:22AM +0300, Dmitry Baryshkov wrote:
> The upper layers might signal multiple sequential HPD plug events. Don't
> take extra references and skip all further HPD plug events until we
> receive the unplug event.
> 
> Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This change landed on linux-next as c354a5ff0cef, and is causing a DP
regression on Nord Ride/RRD.

  [    9.540062] msm_dpu ae01000.display-controller: bound af54000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541255] msm_dpu ae01000.display-controller: bound af5c000.displayport-controller (ops msm_dp_display_comp_ops [msm])
  [    9.541290] msm_dpu ae01000.display-controller: [drm] Using Transparent Hugepage
  [    9.541751] [drm:dpu_kms_hw_init:1193] dpu hardware revision:0xc0010001
  [    9.718545] [drm] Initialized msm-kms 1.13.0 for ae01000.display-controller on minor 0
  [    9.720976] msm_dpu ae01000.display-controller: no GPU device was found
  [    9.774131] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.827722] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes
  [    9.829897] [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  [    9.879727] msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

I just sent a fix [1] for that.

Shawn

[1] https://lore.kernel.org/all/20261209131935.604069-1-shengchao.guo@oss.qualcomm.com/
