Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425870;
	b=FvOP/o47nReROWTo8gf0hmxBfHDajUmP0WLmTxiVpR9ccPVQ2RbHnF1G03+G1leNFm0s
	 RdLuDEarIK6TL24e3kvpXOi8b3mIdABidVqcRefleaLO5L6RramloIYp3SYCOU8HqZE9h
	 C9gYmFjjARcJtm+Omfalz683t48Q4gsblvaFAmgNEAg6OzaKaxuocYh+myr10Lic/EeOQ
	 rqLbKv73CMIvUO+tsoWbQEqvy9ZwYMv6WKR7+BJFxbeqz84KZMCNcXPdewDiMyzMuAflW
	 ITPxK8tAMs/UgmDirFZC4OX8z7jVjPT7oYkSm9ydG/hfCbQgG9KDDQWeweXO7MAY8Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jdbEoCsF+m+esrhe6BsbCxI96otsdug/dfbV7MvhO0U=;
	b=jgn6tdOy90IHcUPx+VbgRP1J9paIh89oIYZ/C+3bwDy4cqfh+xC3roe8XEaJleqCa401
	 Ih7Frl4XovhRrjWTzvmzrto2UGyirgQGLBDrIddXPYyUSO4t39nxGTr3RvBCjkWQsxeuu
	 ilYouW4m3XMifNZ5IUOJtBTn3M48Vv3vSFjgOv+6Qr7BgP42echdpOK9TxjXjvtyP5vCS
	 gcwoLtZlzV9slmraaE6gVIquK2j2pJX9AfwH+uyylqpgGfHdRmu8Ak1y9I8Z0n97YDio8
	 mNhX8smsaPhIBnNK9XUX0+PugRqE9axlceAO4csxaUYtkVv6sfT2ipj71L6gGWW4gTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAthJqLg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RA9b9vM8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED87B606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED87B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LAthJqLg;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RA9b9vM8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Lbxn33647207
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 23:11:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jdbEoCsF+m+esrhe6BsbCx
	I96otsdug/dfbV7MvhO0U=; b=LAthJqLgDVWASCXDQtKO1Kt/BB90uHMqP0idQA
	lVCRM6n+uy5ke2YJEW2Iz+Ppw4oP9jEJ+wkLfsTlyYns8M/BfzEuV+cKOLw2N6DT
	R/6jNJ6AH1s2YishswAGdyTgsCLj6XuR20OSRD0mLWX8dDLisv+F59xgu/HjCENM
	s3APdAZzMmGf6htFzYR2t+rHhatEPRYb1VM8B73/7gxzpwqZKsEEe7cgAvDUBPek
	qxVd7JuaOHj5VcCrSRtqnnFjY3F32Yy+WxaAMx30buPYIxNENIkF3s4YemE2246u
	EOaT0KdJUXhCB6xoUkHLe5qLoYYFJsFmloTkRJNE3coplbPw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3tv8j42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 23:11:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso306418185a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796425868; x=1797030668; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jdbEoCsF+m+esrhe6BsbCxI96otsdug/dfbV7MvhO0U=;
        b=RA9b9vM8K20PJ6KZ07IDYtqSo2CtMwqohSqGI8/UKgdaTYXpb3yp1TuaXbHWOcpuoX
         EeAU/v24CqCnVFY9TJm/a2DUOuxZdOAbVA3fI88bBosO/pa7HvfAlTNsXaecVyUx6umK
         D8FfyYQ+gQCoiSJVbwEcoBJ/dWCMvVhPrm/jvSm5exSsGrzAAUvMP0qzSIcWG+njMrL4
         a+EkhEG6m7bkl5DOfx7F+lsnSANwbpkCZSw3wDq3ixkGrN6/777hklJFtXGCegtWY3wj
         y3lBFfXIJvqX3R45Kcwd667rNB1t5lENxGyumRt+1aMnMlKiATeSBx8J3omxPKK4R4zd
         csmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425868; x=1797030668;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jdbEoCsF+m+esrhe6BsbCxI96otsdug/dfbV7MvhO0U=;
        b=eIKz/QBitHAspOlqNC8w+RJcwnoZknTrAAO/GKvucLXcvCRcdGpRGkZQqBCKOXSsdk
         HCR8AyGvgcVT7dffYiMYIj0luiZ7TkA4xLFIvDAJVpCHU6PRzrCic63AMr49YRB08BDf
         AH5cCCnYZK9tP+n2pz1J6zB1P3yyAbd6D6WrOwQhq4Rmo3LDDfsfnwxaRaCenIW7dhyf
         w2kbqo/JI5Z3kp4liU3bLd6/umOajYRjWOVuzWcmApB3kSefErQxYuai5NAbKOIIXNpa
         FXITk+BbuJ/5olfTwyI3c6781JUNMYD0i2NpJzBlTNaTALihMNS6gkFDQq7OTpWE3wdK
         Y01A==
X-Forwarded-Encrypted: i=1; AL+hErFk3dRx68eUYENcq1Km9di97DRZe1yx1me1ugM/XSMD9r3FIY1iGrvjv7NT5dHai0/TCylIbYVEG3uS3RGo@vger.kernel.org
X-Gm-Message-State: APuU4Z/F3I+rk+4rKZkLdPjFu0O3wGgKhT2iIm48YlHS/M24Y6UL52kq
	OktEvwY3n4lBxkKdlyktsek2/Hmp7YX6vSXxb3L14XLgma7bN6kBxf2/Te1MbNXWyu7Y3tQDCCv
	P9iOGoTDsGhOU+/tpQZAMytJOuen80cEtRYc2akov+YgP4z9TrfDyTBuJggd/FsCM5nYY
X-Gm-Gg: AZFdTZfwM9d21v/KiCLmtWvrFBl/qvVQyJ5cC/2fsKiZN9i3mMFIdierRC4GfztPfd/
	1gMDKT9/ndY99yu13tq/Sd67fIVKXi9CHj/AFb2rpRZO+h8uXeXqHJyux60aZOoOuqoaUHuiUrR
	JHXfaEGU9DtQzMi+Xr24ZoJ74KhvMqY9yB03TdFaXFU5zilgg7nX7+9uUW7UpsMdpDD9BkvPw8R
	8nvQ8RjYiO0/FSPkVE8cHfwXwZOwq5I2CnVl3x7+Gme8rtTCbNDS0svFeCv1q4MzwvDdchgnTdU
	WmVprKFssTypBCEYW1XZSTwaR8ZOg3vXeCVRhRxnbbqGYqJmdk50ypzEHauKXZOg27UNBShs8E7
	F+tnfLjyf+3WSWUFSOUBoqFjTqxB0QhvtmE4DK0nJaQTDNbYfqbUgn8vgb4PInQ9MrIBeOErF1L
	knlU/FRaF2lT+WJYdXk8w89RQxTrPPr3orU17K5CQwpZarpyW9F9dWQW/Ov9/o1D/u2d15Cu+uG
	uI=
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id af79cd13be357-94a82dd3acamr602677485a.49.1796425867854;
        Fri, 04 Dec 2026 15:11:07 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:944:2e2e:69cc with SMTP id af79cd13be357-94a82dd3acamr602671385a.49.1796425867325;
        Fri, 04 Dec 2026 15:11:07 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm89985585e9.12.2026.12.04.15.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:11:06 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Sat, 05 Dec 2026 00:11:03 +0100
Subject: [PATCH] drm/msm/dp: read eDP sink caps from .atomic_pre_enable()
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
Message-Id: <20261205-msm-dp-edp-hpd-pre-enable-v1-1-deb11e490e62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7SS0UqJexbCg7QBjpDYdMCaEu
 zvK4i9eft7bQKgwCdyqDQq9WfiVFMypgjD1aSTkqAy2tq2xdYOzzBgzkm7KEXMhpNT7J+HZ+cG
 466UJrgX19Rr482/fu4Nl9Q8Kyy8I+/4F1gAaVH0AAAA=
X-Change-ID: 20261204-msm-dp-edp-hpd-pre-enable-35bf15984c56
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6179;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=MdD7/J3RBaWvDzMLb7WwICtV3LFLIvgedrJrP5GfJFM=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrE0iJbFgZnMd2JNx7bBwnOTbLfl7Gc8yv9+WPW
 2AwVWfn9WyJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCaxNIiQAKCRDxFAhMCGER
 ESHLD/9VxPV9O5f0wE8tplmM2pQBfAXGxLPbbjm1HDMXaQkT2SkEzNQMI/tEKLEZw+BnbPQnieI
 AxySEgmceSSub1eLDWU7BHWOiR+qMRCYBY6D6dcMG/KRFcTZJAdXSdEErr5BEan017A+HDVQE6i
 iQ+REP4je4HuvC6JIfFJ19rayTLztGQzigTvHhxRfWigyBx2g2xluVjGeP891xcT100y7m8VPfU
 lnm4/gw48IFDJ/Kg9GreocdojvUrvq8TWuAoSSoOAPngbXdOvlej36kWYtchaXWEHqiH9YqBUMN
 yojzuRycCQMdlu97PqtnNEtempbHE5Uuyobfsw2zmSppCXfcz32GO2iTzC2zQnDm9JUDbG7H6M2
 iOaWdDyaQN9yKmwzXDmv2cDbKUIhBpw8Y4ilWuPjphIYk67bpcoGLVrtO5GIqrZFCfTyj5vXVSM
 URAgTdYSHGDIzos2uztQTb4BNxCnWS3ws0orQ2Tu8V9YVbgP94EMRJj4faclq6wEoHgWjp3RrWc
 NO9/Hsj+a2AqMPXv+pFOh15IUrWA5yoX8eqJny1RnrylmA4Mr1DP2uqaAL3i9oe+MrAQ+fjt6oe
 WWMR1jdD/rXttJm6DE//x9TqGGhtTGKMCOfGG+YfQJ77ZVdQ0NBVhDod4PwbvQ8hxaM6zg27OE8
 O8YCcsIwCeeLyQA==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-GUID: LXgszNn7p6fcLDHBnEXNwaGpNcEHDSjd
X-Proofpoint-ORIG-GUID: LXgszNn7p6fcLDHBnEXNwaGpNcEHDSjd
X-Authority-Analysis: v=2.4 cv=avAnmiZV c=1 sm=1 tr=0 ts=6b13488c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1DJE4BK-_4Y_DFwIpUcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5MiBTYWx0ZWRfX8MvOAp8ZT5l/
 vTCJ4dk/YX4TgyvrtfqaLFaEnDUYWN8x4eAViHQMVyq8YF1STApv86GmWGm8rbK+tVBic+liHaZ
 td3Y85BHQr3Vslimm6ZHxMucaAMvGk8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5MiBTYWx0ZWRfX0AThhc/lVn+4
 FEjuc5Kvnna8yKAexBDoa1p+X1H2W1FvL0H6f5RnE14hdWgygEFtmwVMmNy7e/RnRVNSpU28kyA
 Afmlt0Kt/07SQ6eLK3UkZTghbim0ErlMU4Xd5HmscRhQCeV/K8Mf2+83AZcFQ7ZgYP4Vip23jSr
 n1/hb0gt8ziCub6DqQy/ck0CHd++Nj+k/d1INalwXb5OECu0+NY1rSJlxhxY4iMIVibJfhxwrNK
 XJRaJa6z/4Mva81pc6xMmI1hBdfBBqNCqj9T7F9iFRjywLp7ELaDeGLZAu4DHCeTrg6Vpu50/kW
 PPan44Cg/aRHMHeptMhINiQp4oPstOz69U5YQOmKMPOT/fAlbQvuZb8UrsguCvjFi6FFsmx39v6
 hFBMTvnSv+3CEDOzAbpf3rYqFIY0wEflBhBppb+BIrDBVBKGjFJbireN/wvxxnTFcOWsQ2BvztP
 O4Lgwl655LLxxbL21dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 impostorscore=0 phishscore=0 suspectscore=0
 spamscore=0 priorityscore=1501 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612040092

eDP has no HPD-driven plug event, so msm_dp_hpd_plug_handle() -- which
reads the sink's DPCD and fills in panel->link_info -- is called from
the bridge enable path instead. Since commit cd07d6358840 ("drm/msm/dp:
drop deprecated .mode_set() and use .atomic_pre_enable") the mode is
programmed from .atomic_pre_enable(), but the eDP plug handling was left
in .atomic_enable(), which runs afterwards.

On the first enable of an eDP panel, link_info is therefore still zeroed
when msm_dp_panel_get_supported_bpp() derives the maximum bpp the link
can carry from it. No bpp fits in a zero link rate, so it falls back to
the minimum of 18bpp, and the panel is driven at 6bpc, with visible
banding and washed-out colours. It stays that way until a later
disable/enable cycle, such as a suspend/resume, reprograms the mode with
link_info populated.

Move the eDP plug handling to .atomic_pre_enable(), ahead of programming
the mode. The downstream panel bridge's .atomic_pre_enable() has already
powered up the panel at that point, so the DPCD can be read. The
matching unplug handling already lives in .atomic_post_disable().

When exiting PSR, the eDP .atomic_enable() skips the full enable
sequence, as .atomic_post_disable() skipped the full disable sequence
(including the unplug handling) when entering it. Add an eDP
.atomic_pre_enable() that skips it as well, to keep the plug and unplug
calls balanced; this also avoids reprogramming the mode, which can't
have changed.

External DP is unaffected: msm_dp_hpd_plug_handle() runs from the HPD
path there, well before the first modeset.

Tested on hamoa (Lenovo ThinkPad T14s Gen 6) and glymur (Qualcomm Glymur
CRD), which on first boot see their eDP bpp go from 18 to 24 and 30
respectively.

Fixes: cd07d6358840 ("drm/msm/dp: drop deprecated .mode_set() and use .atomic_pre_enable")
Suggested-by: Dmitry Baryshkov <lumag@kernel.org>
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
The ASUS Zenbook A14 (glymur, eDP on 2 lanes @ 5.4 Gbps) also shows
18bpp on first boot with a downstream kernel, but doesn't light up its
panel on mainline at all, with or without this patch: eDP link training
fails. With the Glymur eDP PHY series [1] applied on top, this patch
takes it from 18 to 30bpp on first boot as well.

The PSR exit path is untested: psr_enabled is off by default, and none
of the test machines enabled it. The new check in
msm_edp_bridge_atomic_pre_enable() mirrors the existing one in
msm_edp_bridge_atomic_enable().

This patch was developed with the help of an AI coding assistant, which
drafted the code change and an initial changelog from Dmitry's
suggestion. I reviewed and edited both, and tested the result on the
machines listed above.

[1] https://lore.kernel.org/r/20260622-glymur-edp-phy-v1-1-814b45089ac9@oss.qualcomm.com
---
 drivers/gpu/drm/msm/dp/dp_display.c | 13 ++++++++++---
 drivers/gpu/drm/msm/dp/dp_drm.c     | 24 +++++++++++++++++++++++-
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..8e663eb020cb 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -637,9 +637,6 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
-	if (msm_dp_display->is_edp)
-		msm_dp_hpd_plug_handle(dp);
-
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
 	if (rc) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
@@ -1461,6 +1458,16 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	/*
+	 * eDP has no HPD-driven plug event; the sink is brought up here
+	 * instead. The downstream panel bridge has powered the panel by now,
+	 * and this must happen before the mode is programmed below, as that
+	 * depends on the sink's link capabilities (e.g. to pick a bpp that the
+	 * link can carry).
+	 */
+	if (msm_dp_display->is_edp)
+		msm_dp_hpd_plug_handle(dp);
+
 	crtc = drm_atomic_get_new_crtc_for_encoder(state, msm_dp_display->bridge->encoder);
 	if (!crtc)
 		return;
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index c1e4147bfef1..a26943adf37a 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -136,6 +136,28 @@ static int msm_edp_bridge_atomic_check(struct drm_bridge *drm_bridge,
 	return 0;
 }
 
+static void msm_edp_bridge_atomic_pre_enable(struct drm_bridge *drm_bridge,
+					     struct drm_atomic_commit *state)
+{
+	struct drm_crtc *crtc;
+	struct drm_crtc_state *old_crtc_state;
+
+	/*
+	 * When exiting PSR, msm_edp_bridge_atomic_enable() skips the full
+	 * enable sequence, just like msm_edp_bridge_atomic_post_disable()
+	 * skipped the full disable sequence when entering it. The link is
+	 * still up and the mode is unchanged, so skip the pre-enable step too.
+	 */
+	crtc = drm_atomic_get_new_crtc_for_encoder(state, drm_bridge->encoder);
+	if (crtc) {
+		old_crtc_state = drm_atomic_get_old_crtc_state(state, crtc);
+		if (old_crtc_state && old_crtc_state->self_refresh_active)
+			return;
+	}
+
+	msm_dp_bridge_atomic_pre_enable(drm_bridge, state);
+}
+
 static void msm_edp_bridge_atomic_enable(struct drm_bridge *drm_bridge,
 					 struct drm_atomic_commit *state)
 {
@@ -276,7 +298,7 @@ static void msm_edp_bridge_debugfs_init(struct drm_bridge *bridge, struct dentry
 }
 
 static const struct drm_bridge_funcs msm_edp_bridge_ops = {
-	.atomic_pre_enable = msm_dp_bridge_atomic_pre_enable,
+	.atomic_pre_enable = msm_edp_bridge_atomic_pre_enable,
 	.atomic_enable = msm_edp_bridge_atomic_enable,
 	.atomic_disable = msm_edp_bridge_atomic_disable,
 	.atomic_post_disable = msm_edp_bridge_atomic_post_disable,

---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261204-msm-dp-edp-hpd-pre-enable-35bf15984c56

Best regards,
--  
Loïc Minier <loic.minier@oss.qualcomm.com>

