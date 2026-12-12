Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117458;
	b=IbAJsX3vAnrPIZ2QHLa19OS9LZr555SKy99NnBYWy1gfK/bwMpw2mPomIIYHrBJjqL37
	 Zdpz+NsAZi4oTBJYGcdnxYIyqy58gbNAfzEnhkHnjkavp6FXPSVQawdU0MSM0xTuj8YIW
	 3kOccPHcSK0qTr5v636Vnxj7oxVVk8sU6lFRChSx7asx3W7NjHGzempzKaBG0BEU3XL1h
	 uHUV3DTZHZ9lU/1V0Q3fC9cvwUIvB9+0r9rnZXEu1Fd0zeXK1LhQUWjrGgJsiWI4QLZS2
	 3smdABdldpSiOXLiypjdTE6NohGz9F/08W6KEuO2f2NcAgpEFeM4KRLAdCzo73cUQQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117458;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=;
	b=rpleR7a946eMJ2Z0HGwsz9c48B/g/X+/XioXBKUXTjczU0QBFwH5fkT72ibv5JtTPuiH
	 5++PqSEw6dOWJRCdTQzxE6T20DIHYurmB4ETSGK07QS/Umo1EjMMm7l101CroKX8N6JZo
	 jX1ZJAT47GF+WBKFbmlnZTYgItW18AL9y2CrII6qYRkPa8Cf0xfnchfEC4QxhxH345Fu1
	 Okv+UUgiVvXMqrbciE2kDv2V3pKkVuExwgNUw9IRpacdWfoLhQAszPNB7Ewdm8yP9iikt
	 yelK853243kDMwx0ROFVhOM/rD2huiaSV444vgWwmqKVh8onjL/7MZ6ur5OiFB0k2sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euZtRjAT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haQFFevs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7BD606A330
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7BD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euZtRjAT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haQFFevs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIdsv9874035
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=; b=euZtRjATIsTgjWRd
	d935qvQ+z4/H3gVornkscTnNnQXcZaMq0fICOLl75EFUmbbBqQXt+zZJJE++69Vz
	Xb9myzDdjkdNYRrjOnqwmWe8QOoRiQsWbu/fmHj8lM6UrkOA6Rpt/dA3KVPsElpc
	JO6W7nPAh8RX3pfKxR0mlpgI4wP9QE4cW0ZwNs5Sfonb28mQeUW71JQUCH+gQbl/
	G0v+9CNr8RLUd8IEufltxtg/nVDZcy75+oVhEarK0fzJhVyVPL5wWoY3dG+igDH1
	rQ83dzaeSNBJNyBLESKR+7WsAVMcxoNAZtt0orXE422ExAgwHZbat1bwqKiRNxZh
	oteqbA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9m9u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:37 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2c49c3d9so32063801cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117457; x=1797722257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=;
        b=haQFFevsImcg39KsGi8xgu9mXpCtOW4RFNWhoUr4UhSaVEYijZVKWvp7JVM1sKy56Z
         SjO1fYA09A0Ur2bKqyOcrcpVmFSQttL12phsw2jUyzc235ziJb5gPdACXW4ANOkbwKqM
         MNUCgh0QpZE6sPYm8ELodKDfMwJlyhCorL2PKFkYSjPFXlMR4RsT/xmLW7KDDwIOVICK
         6anSv5XlKxL2K5V6R9FqSKjQSipfcksPF8PWNdlGFMVhQXCXI76Almpv4AwitxPVuQ5t
         iQEIX63vsRgLKkfhH/zQoijFRPUfqUxeF/xA8UW5aKQS7Dt/06730YBHqtyEwJp7Gouu
         X47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117457; x=1797722257;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=;
        b=eZJWCr9O2j7+8pY778xOm/PDWgKyU76HAG/3/RKmmtIhIYmf/T/aeMS/FXnwzvsfjX
         9xdFNmhdk4+ulhkGIzNwXicsNh8G6SnRKSrs1pmfBhABF+CkDBy6qhe1hGF+hpIOzfjm
         PBZw0HKT+QGCN3rCCnZLbtQnO19lrEIWJwQ4yDGnRx9T28x3IooQ1K+2rRvahxftiaxs
         hjfjDGGlrmP4t8XmnRclWCJH6XS7Lnkn93tAM1vFDElohIxKU6bVa+rbbgEcFnBpwOoq
         piaiSEOMhMiJBI+pMF/KlQv5f8+eOTH3Tn99unFwpJvIeiFVDLfHf9vMCGAzGMHnObbm
         nfnA==
X-Forwarded-Encrypted: i=1; AL+hErHL6HNgmQN7k6h1lcF63qGxTZn6ihTEsGv6j+zVuOR9NNnsHleii8iEvuFfoAbrTVAuilBtlsszj8ofWoEw@vger.kernel.org
X-Gm-Message-State: APuU4Z82qUUHdOo2jRQB97AAeeVu6mrJXrOpkfRQcwEahgPDMh7J2BKA
	pkE18gymunOdc3W5Co3Sl9yB5DF50iU5CLmcQzQzvjO3B4xntoKfiZVYQNJhnDyYKEdxZ963Vjr
	ppJ2fVuVc9z1Ge88nLdDKF6WAqD1F9kCKDIrcOk36MO1ifDaVLuQP3VkwIjgqPfGmNw/O
X-Gm-Gg: AZFdTZesCzh8GGDiWYV6epplhwzo+YikfT+faIZgWmxNOKZCW+pE9VlEY2Lr5IF9CFQ
	X1clxLJOLRdmqybN3M29l/PgDhrDpduxbpIEQ9HbH5AqsZwJtzPFzSW+s5Q13EmDQRF/OEsnJG9
	/1PDEDc9Ll/WtQZejf26K26ukYvmTX8qGqCkG9+6OxyLNdopgUJLBPosn6+5NVXuK25voWIVPdI
	pvuULgylmHYrqkx+xL9zRZRKfA8B8XOLHSQkxx0w9cOvJRc57z6ZR8sew2hvkJNLdt1IQJyIRr+
	ZhQW0RcMg/GltC0juS1iXl08TTCxKTqylyTNSxc+/9Ow7go7jSckou9dyPE5c71ocz4Kgox3ygo
	c4KxbgpyFS+30WTb7r5AZrtiw6uPXZLpKiZGOwHdMaHfoVUVost6FVXp0xdKWzsgMIcK0NTIkGi
	M2zXXydS9McOFP3644hv3w3NY3gDYg/u7efKcc8l9XSVViW+KjrP0y1D5dS4BM4Q==
X-Received: by 2002:a05:622a:451:b0:55e:af25:34fa with SMTP id d75a77b69052e-55eaf253ea8mr23427871cf.10.1797117456587;
        Sat, 12 Dec 2026 15:17:36 -0800 (PST)
X-Received: by 2002:a05:622a:451:b0:55e:af25:34fa with SMTP id d75a77b69052e-55eaf253ea8mr23427641cf.10.1797117456093;
        Sat, 12 Dec 2026 15:17:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Anton Protopopov <a.s.protopopov@gmail.com>
Subject: Re: [PATCH] drm/msm/snapshot: Do not keep an error pointer as the atomic state
Date: Sun, 13 Dec 2026 01:17:25 +0200
Message-ID: <179711279306.3092400.295923990357520857.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
References: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+zQH6IsZbuW5
 Wqs9Hk++a5Wm8mdCuQ8J9CdBqKR5GMuLVEUU0DXfbHCubYtqlIZIA5DqIMB7lyvo5Sz4R1S7r2/
 yqmPp0E5HGRG8SQoDx3qELPr91ZbN9c=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd611 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=bSuD58uzutuf4MaA:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=e5mUnYsNAAAA:8 a=ae0cUQZ2LrffOYrzYW8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: -aImP8a_RAHzUs8p3ITp0fCAVZfk2-gT
X-Proofpoint-GUID: -aImP8a_RAHzUs8p3ITp0fCAVZfk2-gT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4DHuEDMssN+o
 sp8ZDt3HHoDv6sQCIHVmMbI+422k/vWcXsf8xJAYK/a5AwxvI3KptDNKF8cqPhgk7VoRnAWPRJE
 IoBV8fF2naNbP3+p6waJ680h+cXK7t5cHanneky8k57A1W+OgTDeIsfU+qgGtoMGVa6iThMGc49
 BV04c7sH70ML5k1/nRlpPVBW8cPRIjEqfX1Lq8Pmyv3vW5TDhH91iLOxIBzNaPVUepeFd5a8XZO
 q8aZlmyCVWhN6R3T15a46i1ipEh7volrfcG3n8S0K8FwXnA1KE71ptpFB38SaHE1ERc2r2CmOIJ
 pLFSPbRpeAUEyVpCKmghKa0Hg8ZreKt68dGrEyebPFZnaVuW+muVzIsknlvpFVkWLWIzbF/12XR
 PpgEgtxi7xVX/sW7pfVxWN/Si4IZDMGRx4wgyazbi1+WNjGJrR15fpoLl0O8ODPAjA3TmBMhwcT
 9rgsBOCtvSiA9ptf+Pw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 09:30:50 +0000, Anton Protopopov wrote:
> The drm_atomic_helper_duplicate_state() function returns ERR_PTR(-ENOMEM)
> when it fails to allocate.  msm_disp_capture_atomic_state() stores the
> result in the disp_state->atomic_state variable without a check.
> Later msm_disp_state_print() passes it to drm_atomic_print_new_state()
> and msm_disp_state_free() to drm_atomic_commit_put(). Both dereference
> the error pointer.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/snapshot: Do not keep an error pointer as the atomic state
      https://gitlab.freedesktop.org/lumag/msm/-/commit/e59005083425

Best regards,
-- 
With best wishes
Dmitry


