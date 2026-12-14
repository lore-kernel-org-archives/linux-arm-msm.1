Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241839;
	b=cfqizx1gY5pR/ua3SPZ9ASsbHfwumtXH7j6q9HgMWm2i9htvwn+j7gBW0KzWT59Rq8i3
	 Zg7iYsXHubByaQpM5pUHVsFjymO5ssH3czTHuMVEOkWVy8gdRIfGyXVLWlk/11Y/QtpH7
	 SImgdJkPMH0mPVhZakrm8TsFn6x2TUWXaMba9NXE2CUmcyPFRG7bA0+VJfID0xk1v/FGK
	 OS/lsv9CSzlSI6dE9PzcaHf6IblAItQIF8D+M0KdTNFpCRWBDsVKEDSIe+pWD5m8r+kvI
	 vI9vJYd7rIfYmT317NJmQ1Z5Gx3wZg3jPKu3km2ITs6QrcuH+Oeq5ybSrRojf3+mipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
	b=qrBrWdjho0+kv1rE1A89p8YRaZ7Rsv/c2xba/8bAGl2ews8lxbd3XIuK7v1NkVDEIY6r
	 Hsiet8U+TbrLEbdgXmfTpIwidUR1y10Yq54e20VNn8mTf634Tr6HFS5bv9oO3dF/Vy03c
	 ciipjGKGWqtWE5H7V/VttQ+NUT5ds3dV2pHpRVFKe1ERUKuQFzCfU5HQ0atrH8sIi0cjT
	 bmC2Qk6K2N4TckjnfRwEPNxBcIFZ9P9rdGxxJSHumpSHak8432AzQ6dSsMd3y55FriKjz
	 Y5L15G3zck2lJAO14cuqw/QbqS6LBO25W+5r1GcQjBfAITTL0ZUsto6RXfjBu9yDqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="O/bbhA+y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiCAfpgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB4A606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB4A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O/bbhA+y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aiCAfpgL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VBng3409036
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=; b=O/bbhA+yB2pQvcg5
	BQtJ9my5lpKZ/j2RfOZTvGlW6S2UGG7+dgWvbtFixsQHiMYIelnR363zFXIs4b5p
	SndqPcCNKBTPVeduiLdpXMhm/PhTetAIxjlZYPzFZV+FEAVFF3gbD520SKFqrNHv
	zUPw2KbytGskRzvNQDi4cMOguBtEFuWis0wUl19pd3agvOyw3nYGvx76GqIc8UkK
	CK5yZCooqYqyxAgsliXWjDzbrS68YgNpBl4JzvDWMK6GqwT4aWGdZ4cVcIGHlm0v
	CQI/jjvanKlQvUA3geu5RoyWOn6A7cCleJCtzP/sZQn0OXXbrS8z5w63hUM6OqTW
	4vv1XQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqwcj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:50:38 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e4825e0729so3464746b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241837; x=1797846637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
        b=aiCAfpgLJ8M5lSCDa+XCy4Kylg24Bj8+eMu22lovtoz3KioX0AmZgeGt53C3cgbcqv
         IkD9Nj9FiEWcGTiaSoQRmxwfvNSL3skgDrzPZfGiisNhXCpPAmb6KdyB3Pn63cIDFvzX
         vzoEcZrcS0fEZjG39+qO+WF5rUW4jUk2dWufN3OAXdSO4NNl15iPA7fe9RMzMmCru9Z3
         Ng6ly5gm5Sr4KuLusjkNWY3zkgW+UEI7PYvI5I5W5/02u6iTwEXH8HBmrCyac5lPAaUU
         aORfz1NV+uDn09OOA5oqiKMX7p3iEmm+EE7LvhLQIFbOIU/Ydzvz66sj+se74GKo2x6N
         vffw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241837; x=1797846637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nynzq+GS1TLZNVnCkBTPiD1U7Zp895pJItZLJK+ZJo=;
        b=qGzfZqMvaJx80E5mMiLDLI0kvBEXLa2KN3Jj9L6bER6p1QC1IEetNKKTFUDJaBPnS7
         d1NSQkYKu0u3CQPw3Pb6ssgNYj5W+E5MvNWIQ5Cm0VScnkb74KfIu0ICBavvfxma6Wub
         NLuT5bGv7MaC0D8zCV2ss8Qw54JDuGyefMXSTNHDMtTe7MdQtvqEa8lNKQsdpe6Fcr2l
         3lBErtXUejq0xvMkr3KEC1B/dhvaTKjGY5JN/6VrQCeUxd5OZsUPUnp3iim7mjWK1NjE
         CqRdNwPkbQb+MZdXdrwoGs99XlEXW5ET+sYMSzBmZHYPTxEBvdA+MXnuOhICdQ+j2ivf
         Atmg==
X-Forwarded-Encrypted: i=1; AL+hErGBTMiOpWwviLIRj8ZQFHYaN/cSnOogGAxfzhwuVIde3Fyueh5Indvr/Qk+LVPWgVFHtF4j2nHndEjeXN7k@vger.kernel.org
X-Gm-Message-State: AB4q+uFtzelTCnNzafoDx9+jU5P4TqRRDzRpplLkAPlGBcTXw2Pqy8r8
	IunqXSaZeEeZM19/kNwFZgsR8Qy2ZebetEtsYEtGbpmYNZmUZveVYQrW7q3QjZDf2Qu2CIp9CRn
	lgk9WZGzJfPHpxSMQDH1aCtBJlH6BuSPOETS80+q/FjNw9Xjuy7ofaHInCLSVjsTPy7Vv
X-Gm-Gg: AZFdTZdTJwGqBNN+PpSvDtgHAzPH4NJKQ2YVUgUjwKLxfLcmLy6yFhUFG7sD1uNnaAL
	AHDU/ZGlZxyM1oazannHrtE+vGcHft5UxC7v7cemzJuGfC0rkuCakfy3pDB4oNqQD5Snqfy3NUC
	ja57i2Gphkre5Y2L1wFn4W4pSfjGGFIbAs9mn8PfWG7DMPz7skyinMVtyPR6QlmRJ+TpQHFemuV
	fC3XCu+RuMgEjgL0b6U/xg5YmWu3t1qfQegfyi5W1YMZivbmoDfzEOSo14srPO1RoSBxALX2OoF
	zTWAfIvv5rTkc9h6f6SteElh8pk4wEn5zE6nnSmOCJBKYF2Z6feHgV8YlyGNI5+eJvlJLauVNgv
	9V52JYNAMChahaa7NA/ER2LhMJVvRhr10AtnYv/IXyLkj11JHKI/9eARu6OzAGsfH46wWhuauMj
	rhOZFs
X-Received: by 2002:a05:6a00:2e02:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e984cd40b6mr5537424b3a.53.1797241837437;
        Mon, 14 Dec 2026 01:50:37 -0800 (PST)
X-Received: by 2002:a05:6a00:2e02:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e984cd40b6mr5537405b3a.53.1797241836997;
        Mon, 14 Dec 2026 01:50:36 -0800 (PST)
Received: from [10.218.25.112] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4564a883sm3103200b3a.47.2026.12.14.01.50.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:36 -0800 (PST)
Message-ID: <7053f7de-291b-4bc3-addc-3cf61a4883bb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:20:31 +0530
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
Subject: Re: [PATCH V6 2/3] arm64: dts: qcom: monaco-evk: Enable SDHCI for SD
 Card via overlay
To: Bjorn Andersson <andersson@kernel.org>
Cc: dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, mani@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261105101955.3732723-1-monish.chunara@oss.qualcomm.com>
 <20261105101955.3732723-3-monish.chunara@oss.qualcomm.com>
 <axMafWsx1yK6Wfc1@zenbook>
Content-Language: en-US
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
In-Reply-To: <axMafWsx1yK6Wfc1@zenbook>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wP8q2bT9gn1P4QtIYIRGKtkz3dT57BnU
X-Proofpoint-ORIG-GUID: wP8q2bT9gn1P4QtIYIRGKtkz3dT57BnU
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fbbee cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ISnrlQgaCVGRGYcWUn8A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX/xPYRgyfeftj
 WWEVV5U4qvUk8UZBPThkH6FhQmQ+LG7uqIKeS+4lm5gYC80f4UB2nWPjwxoDmGw3qxBGTtTUQYt
 TJ4jf3GJm9tguNRjr23k6Ba6xB/VL+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX/m7p2FE8zMH9
 CpPYgKgkgEsnIusThz+fkhcI3Nrjst38agwjCFe2Mv4LMAPm6yNtXavIHeuLa1m8K4asjguLcyd
 tjG8Ihkw2r8jJXw9W+fJRnnX9VRPiw+sx0LeZujMU7s7ZYMpahku91mHpNNr3YSHSq8lRHGKH13
 y7r1G3vaP9jwOa6qtp6xj9HWZQeCAVUltf5sj5T6boUNMw3Iimq4AYuGGx/piiGkCJTn0h7zNUP
 85WqiEJXU0+kjtQ7q1QeVNbgELVvHYQXoAluIAviKU4eo8WsfFJM5cu2S3jVqq9unjxocqLsG2p
 9pdF9nObH7YfAVuyFVrCIQDJJ/XWboUcE5oi+Sutw0vyFOPpXmtLtklt2zK6wUdw6VVmUtMtwaw
 pGkTQdRBGeUHt5LBmbO8cBcqGHNuRRoniwy6slAATcmKc9xhwd0hpP90MCiSIFXj2UZfTFOIdMP
 tnXNcXAwcOFKjYckYeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039



On 05-12-2026 01:25, Bjorn Andersson wrote:
> On Thu, Nov 05, 2026 at 03:49:54PM +0530, Monish Chunara wrote:
>> The monaco EVK board supports either eMMC or SD-card, but only one can
>> be active at a time.
>>
> 
> What does that mean?
The EVK board has a DIP switch that routes the sdio lines to either of eMMC /
SD card. The host-controller to both of these is common, and based on the 
position of the DIP switch, it behaves as per one of them at a time.

> 
>> Make the base monaco-evk.dtsi storage-agnostic by removing eMMC-specific
>> configuration from it. This allows storage media selection to be handled
>> through device tree overlays.
>>
> 
> Doesn't that imply that eMMC support is now gone?
> eMMC specific properties are added separately via overlay, the support for
which is added through patch [3/3] of this series. The host controller properties
which are common for both storage media, is retained in the dtsi file.

Thanks and regards,
Monish
