Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502157;
	b=sdn/wu/NCjOq7hfSqtqZZB6DVU26BphXbCg/oFgZx3CnpshuEQhnjz+dguYJVA+FqJau
	 RMEHdWGVtTlY0miwCRhsjMq64jhfvl6UGgliMt4dZjTX3LD18KyulJmx033/OssGDm0pC
	 iuZvogg6KVZ5u9pkVc8ePqCZ8NF2+Jzp3blI7JRvct7QSfrEbh0ZnQwmz0VtsiveDCJTT
	 zd3MlWTywAvPmip0J2FPKBBdJYKV5eQLD0F3/XH5nK6N+SBRsym0r/SPEsOAw04cMsH8P
	 clIfvGT1isUbwCkUOBlhbhjKKcA661+Cpy1y3234GbWMlm5HsVxcJqV5WMm8ykLzypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
	b=RfsqraO9jTNu/+zyD5J5YWcLp/egiZNDdWwPzgRr2D4P4GXRl45+/y5HEVjW8GQHOmTz
	 3e3VFXkkbPMGar/RjCyL78y6qTn+aT2iG4ZXipyL/k2sde99tVhDan5EHWADFVf2lhIND
	 JYy9CnrllNUAW5+j4KF+Vc18Fc5lEAICHdPSEjThpffQ9IG4rfD1sZj+4X4OH5Eg9heEo
	 2KoM0xs3mYfC8xLNGo66KHB/wNVJL9/TlcDTQuMJz0ADhCnKI5pmoMeYRo7ZMPkHsTkOv
	 oBzFVk7TSm6FKnt4iZCB2XzET/uSovqWUIutr78lwIYJ+nqK1Afh5fK2FiKC9Axd/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1743A606A696
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1743A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blKh1859713
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=; b=TaTZJPKHYViFAcWA
	fx8V0bfvriwcr2bNk2KD3HzyfCQLPy1en0bswD+2nMBQoKeoocFGjC0p6DcIkA7l
	+f0//qxQqNl6v2ZP+xGD0U0IULL+YYA0T1TIEl2gXy+VUvz7myYwmlmF3rm7dNhg
	Wf4Sqny48l2iLI4h3PDSer//YI1By9U5MQeNvqLBN3QQR8aO65ZOmXYeH6CuOEFA
	0RGWIwfJ2LxEQc4d6N479OrPo4OFjh4S9PCtDEZ3TQlJLLoDay4/V9OZV336IDwH
	caWZoab/prUsVrHoSF1EWC7VZv1CrmBEWOAHT14T4ck4Gs8KNvASDV3VBfe6D8Bb
	1DhtUA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3x6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so96711385a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502155; x=1798106955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=VvuOEM83wd1vMxj2Eyv99S7nNaDA257Eb8yZhwhGhXQwIB33dxqJEjGXs+xTtci0Ct
         /RzxXtZONAn6/7pPFULzx64JLTBu+He26YiieFwAzT19q5fsqxcPQ43eccmYh+bcTovt
         hD8d5PcDg3BcX8W7aii8keIkTDYC7UsTeT2l4AVAwYn9OnWxrLP1+ZY/z6b5gIzlpVF8
         tI8gdW9RTqpe0JXKBxAAdclnsA4jSDKd32k28ACAxK+WRA9So5C1Xx1PZFObKdW9bmaW
         TpVh3kXbbb/LekkdaS2hBxXsemwnMYEHJ8fg/a/XZUYOohZcjl34O0Twp9j4m/QJ9NW9
         d3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502155; x=1798106955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=L4hgnwRXxtznvN8j7H8/EuvfwE3ybtN9hsQfifDQsU5UYdBud20gHNEdVPIk9ASNXF
         /8OlyUIHVf9H4t5janvI/n/HYPmnZbMu4qN/mn/Wv4vOmaqD3gUfDB3ZCdOU6FbuNwgP
         Q/2vkd8Rt/hd6yuEr7Yq48upiESGnrP2G1ZYT88ODCuRfgsaoC84ungbEbuL8Taal38g
         YSsK6tRzHXoPQ6K5aaQlol23wIk9hOcJ9wgr37TYnxHVBHIj1Iv96l5buVDs/bCyo26l
         +kzfJHHljCvtMTOx0A6df1X7vpUOVoqoUP0/wDCGOeeuVaG5ZwKz19Fb2ZllLhnhECGi
         oKaQ==
X-Gm-Message-State: AB4q+uGz3k5pthyrM/SEcQv/YUNI1AsfpxQol4nT4SOpVNIL2EqNC+OF
	gI3lNUdOk98rsH8vSlwyo46+zRUfZYqhflQeGC/XwDmK9fKb5mNQKL9YFmB6SblCfTje3iyVBpm
	G8j6eFf0feHtX7PHVql+hHIqcrrGRgRyB8sYKnVIO0+t4sj8EnH+NqRvu2X+0+6S2XN5Y
X-Gm-Gg: AZFdTZd9agTJYLcvEpGrQbX+W2QWtAJUSa6cRseG7hGNcU9qR3dqwYPCo7R8ZTU4Qc6
	hdp/BXl8TF9jdtyjytGYZCI35du8tAwFLqqLeShTNFy31s09rEhv5a0kiSty8E147NhEPJNezly
	v/S2JFWgQv708TbohVWQndQaqjNvm6PxbUmOadTv7Dclw3rvuSQ0mrMPA/sHZsBJn64ZjdUu5sb
	5+KbrJjVjb0lDr5iaLcPKrel4w5tew9lsqgJd/rEF6JZC/M3YMitfpmUmJUWAd41pCVjRnq7Ukn
	UI8WCLY+INbTxScUhtUDrHZvjMcxcbQZche8+O4rGqvbPQEZOb2LaITieBf355Tc89z6X7bjUQA
	KBQJcMuzPIgXpYTTwfbkM2rgj4m2I8FVfWkovjpMxYqWxcXi37tlrpAluDvAley8lT0ANB09i3r
	n9MmWkHSirojfi6M7ZH4YIWgUnx9Pg+V88jDVrGuVayrMeiBT69Rto66tE779DAhNZ1kULS/wu
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137937085a.51.1797502155292;
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137933985a.51.1797502154785;
        Thu, 17 Dec 2026 02:09:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:58 +0200
Subject: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit restarts
 to ten per second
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QR0FVzKQMV0dTQMrfHh7slnqUNg1yE9mZKY3y2Y24fI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TB0iXo8dU4RzHq0z4yryOPTEJoZANAFM9lr
 ai910wEbl6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1WDHB/9lEJ8qlYKbQzUtORc1aWSyDaFa9+aJpSXHdiK3sEsFdYZospfn8Bbz8+m4J8SmNPzNBYz
 3XkJLekm0njEdoak9rpNXbSco94DN9vXNTvQTBOtJY5LDeFx8ZRqTiOPyi2yCYFA+nzYKqhGGFn
 6ga9TxDYlEn2TRsMyg/TYIQcr9tAWyo8ljvphUa0OzJ3Dxizn/2mmoVIwKTxUbytaSBRQ5YQLbL
 bJR+4a1JdVtCX0XKi2Cn5UcDxUkT4r17EaslpwAnx5a3fGJJGs2t3KxchR0/ASU/e8OzjGrEBNn
 ukG6dsZhk7Q6D9BROln/MmDS6enJJs/R3G5lFWIL0PyEbH51
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX84hp59VPfS4m
 0mCIKOc6lkUllftWFYljxF3DbwIWwBlu39v78/Fz9mVddIA30aLn6/z/0oYIMRODUcDCfYjMM01
 3vtnkz2uWX838SxHzX5ydGM0bC/s57E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2h2cSIh0Aa4y
 +hGQxv2JLIiezTifetgqGmIsPH7C4k8wOqqSbxf9JNl92svpD35LLUeIq0ZpqnIL9aj13PSyGm3
 slDMosfmBpEelwOJQs478KyixK8+SQDdSHoMVg1Pguq27k4q2PJnUDL6ikPTV+rsw7z4fa6f1Hd
 Hwb/wslawnPloHL+iU8j9qtv4oCCU88dZgjhhiTYEw89tzdDKfTHDvQCTQXYss9xEKems6afG2p
 zf5+F5tQKDpEXfdGadY8kA6jc7i6WoECEKaiSdWMEIP/k8Aj8G7RXzQ43a659H6vhVsFTQgedPZ
 aom1tHYmlTln/BXRRqyMxv9clLd9DdH5ueCn80zc4oh3pYXCvhqQyIjVkc42p+e6qiR560O8abc
 +3oRG3MgWCixZrrOJ3Ziv7he5lcrfbhDU6WvjyoVdhorBYqeB5V5P2Blnuz9q+egMvFprcmihd6
 HuxxcAJWVG3T8xCJsyA==
X-Proofpoint-ORIG-GUID: _jeBEnIQI1jVbbdcdtJlRHClvqiQsf-n
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=SDY1R_MP-aHvWO7LYdAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: _jeBEnIQI1jVbbdcdtJlRHClvqiQsf-n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-lcdb-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f7731f4e7ba5 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

-- 
2.47.3

