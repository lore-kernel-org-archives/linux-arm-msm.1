Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647793;
	b=CSJlh3QUrg237z5/prlPCWUg6Wm21OFAwAmywXPyL5AfbxgMMytlOEmiHL6G0Pq+yBkF
	 lXzU0XhVIOnchW803R7iXTHNlcL8bVTbsrt0N6MSUwSdQYgPJ6eusf3OPv1O5w0T/stnA
	 UHs4wqQyFtEVQZoHTmt/Bemb9EEc0ofmmI2JnL/s1APwxThE6bZv0VehyyCn0fE15YhG1
	 tkGB5AugClRGbb32HhY7y8VZqmbpMJu6B+ma15CHLP4XE7NYeWwv4Dtyf70nX3b+DsBuN
	 9LGg1iDeJCeLBnxZo/0ZaP1/trjvx6KrdvqymPZwdd/brbf8pltM9GcM84O3R244OlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
	b=4XsguqWAOteLTbKpWuIb6P8XjK3dtPTINK0OYC5MrBtndnqJ2fUloPGKG6djf7awRtUj
	 0JkDXw9JFS8YSvXxMr3BLm0gBEARrBxbsJ7nldJQVNL5gkSXL5p54qPeRIXgBNQhGRxIT
	 fTwx2eNmjgHortR2gFmLRh4HmrgqPEnOrsF2FsJ0mANHJkHnXbxRpozHuGH3jdarmxxkI
	 E21diZtQ0vvXZpDRGxdZjozF+1MG8JMqWTcocwCn4A4mfoqHrFWSLWfS0Bg/BU5dinDis
	 4Qi/zLvtD2iUoy4CPwBQe3DeVxWQ44rtJHZcXbWRL6l6IpHZwN8cgdIcLEvJgNxahRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i7U5qHE/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A42606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A42606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7U5qHE/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQEGh4162559
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=; b=RveZ5ujZdczMfKuh
	+klrCi//2VljpjMWjIlWOQkynvUIoUFZuKIsMrAiDJ+/027YdUMVQzfneCJ4HgOx
	Bzi5DRZllvUNpC5yY6yo6KU33OFDM9CYk8obNviwHr9B7L0iD2DyvzyoF7m1Qmfu
	DMWjaVO4XicKF00x/0mPbaJBBZMaB/FKeCVNC6BQF1W+SCXgMXEz+q8aJoPjU703
	LN6iB/r+ynfsCNaE0ctK3KcG0Qw3PZuBauPbS7vFi5J7tlr/aH5TfhBN3s1Zci3V
	jOMXyayg0oGl6Pug71KqKye/IuLfwb39PWKmyC2qr/JQzl2WbwVq+v7Z4Zw7E4mw
	f35S9A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0phc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so5916171cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647791; x=1797252591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=i7U5qHE/kAwJDZu/Vtt801yIibayGveVWcJG1Qb1cuuRch3mSNHbSYG/dUqUy9aT28
         HHtXW/L8a9Grj9FlwLsTnqZbYKfCMiAupMhGPVcA/PHtjMZ4vIO5JU2xgKfcc6NdjqO3
         DMF2oSCFIykNlZGrT1D6cWjOUbs/Hi/nIYFf2w8Lmqe+8Ye5s0vFA3zc9qg0TUKVApki
         CZYy93ijBJDx5er8Yt82ZQyzpsSCljq2BW6oI3clb6f8he1Gus1t1URCNQkm2Uza9ecm
         KZjcojV7u8Br8j3UkfeLMvM+QMLNJ2D6Skh8Fy9Mr+Krq7Ry6ba2Vn1mUYnqYgwMrJW+
         V/Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647791; x=1797252591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=YTLCV24pa+2hTNBIQJuHmY+UWFfmMBVSOKPQLZfNqFbEDNJBMrndklSd6V5dqHfeJ1
         7KRCshuum9yJwulQ7zBH2eIvcnyhErGNM40RvvJO8mRVjkG6gqGenkdx3+ImMqdQbsJX
         +ZCu/cgQ6fU3LezsbVl35s8TsoUoQb5JdoC9JRrD2v8IlMk3t+LfQ3lv7mTbUW4dboFy
         cqUIMuIpmN8P9qQETtu1zjOCnl3AyrxiXWJDaCAak9T4sI6ILQlHUmUKsorIgsWnSatP
         RDlyDg6dQ2fMZikhmKdAHxU25ZR5FvJF3qPCcnc8DGeeQbzqWLMLKQliZ3zw9NcJUJWp
         IWlA==
X-Forwarded-Encrypted: i=1; AL+hErHrZEhuIlPoVJYCskO/+b3oaoJr9GvKxIiKbnYo24oiKXnZPbNoOa84HS7wBeqYYGIMeiTVk0UL7Y5v2lC2@vger.kernel.org
X-Gm-Message-State: APuU4Z9lZtd1HlR0KGXv/M5g1ewsERRm9OQztAI1Zb7sVF9puFk2VOKB
	AkRxQ1q7H/9sjSGimmDXriqF5vr+0PicHWh9YFq0dUZiPTDq51xYrGUJjiWWRSTywQxtnsHU/rp
	CK5lwAdfAw/6Qs50yr1Hu9f69yvd4oADnzgS4CtOMC8h2yrSN/eTRL4nxIbgG2tFR+hv4
X-Gm-Gg: AZFdTZdBhWHC8q26e2rUw9uB1adLrXGXwLY9oaEvDPxlxEMq7E3GD8VP87F0K3ymFWl
	WwejIVypL77hMWHRez53UTpxzxBEybWA97A2bvLVk+SG9Wc0HnyIfdLsaOXd2lIbTK3g8wk6MVd
	EKp51ixvH7/LnOnpkWZHgNb5thK/XcZmtmG8ax03L9NA4SmtjDjALL4EY0monKu6ggDK6k3X2Y3
	aQ9LWaSxZ5CNY9OYN5xJMg1Mg3bDg7Cgy8B12SG5spzXl7bW1jZF0BuU4DdlW4Q3TPCfPtqtgwT
	p7FNt1IFeJsADK/E9joWpg90vD7Cl2/w+b8fqROnaxC69lUSJCKC2JueB4AqZikfohPxbWGSrzV
	vqhxcvai0PpuFuFYr8JcR6B93UV/TdwZ1Gm7MoV2QofY3da/AYzckrzCqomrnXtsctretXw==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123372071cf.0.1796647791130;
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371531cf.0.1796647790659;
        Mon, 07 Dec 2026 04:49:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:49 -0800 (PST)
Message-ID: <41651753-9fbd-4559-ab1f-ef7bf130e2be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:46 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v28 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX7UO91WmsS1NE
 r9oKoIAXkqNdS5WEkBTgy8UcetducdRYsiE8mM6RtaJSuFtIOkOAlKpNOIOh6PGeXcPlOa9iPSS
 BoClBiodYO/eeRwZfkG7LK+3ZFm4/pA=
X-Proofpoint-GUID: Lnr7tXleT-e1UbQw00L_GJKNjRBpnaxY
X-Proofpoint-ORIG-GUID: Lnr7tXleT-e1UbQw00L_GJKNjRBpnaxY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxHVhCKNDLSJZ
 XIOSQ/8otuFlYYKzLKfHuR6CTvE5gK6xEqWtxD4PyQp3rhtPUY6jxtUskDt+JtYFAkniSI4BiMX
 huGqrHGXpEoZsj91stvWcK8x3R6/CNocPYqDMHUOVVy0TlF1OiJImVkxkQWxacHoxNEkQNV+QM7
 GCq9LRP06GcYNn1WLtzNHju/8LWg/LRaKyGOV3DAKTYMKWYvL1VFhWX85XtXq8WR8RiOXg5ZDhn
 ywGx7IeoVCrNGCVrrE1f0H4DOrI03+KpLXCuTmijHtQ8C6DP9J3UfDB7SF5XEGLEyd1rUf+E9pm
 G1u7ChflWpET478PTKy0quwa7UK6fw1q77WBsKPGwYDEqTgDlTP7IuL48c+dfPUpMpcw/IZV11/
 hfWPurVH9axIh5ueG79hY2OuHtsERI7+UgV5PmUY/+HQJM7cpGvMTbabiBSCPD2tsHyxGGub0CY
 MKIwLGr8ks6bKljMYcA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16ab6f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
