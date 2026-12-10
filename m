Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900069;
	b=B8VtSOR03/rx3q1QhpF4FJEbqZ7prg7yy9XJwAxWlZIiXt3wjfhuZ/L7PnH0Rx8BhxeH
	 aCHxEMMF6rJh8EiCdwzbyptXZ+kjpLRxIgKjanwpWvvZY2uqwPo5dwAd+k7OSVuoZd+u0
	 hSg3foM0pUeDQOeAursxByctWjaixNR5J5NBl0YbJt6fgjM3Yz6flQgHeCT2cE0iqOREk
	 kql+06FkLRQLKy5WIWYwy9bcpBtw369DidMtHMc510HEXQwcwhBEKV7AVp4OrrRUt12c7
	 yE7kwN+KfnxegWoiaak0N+2ZO1AEDtj4CnP+n9XLRP1lWUQ2SFwyTeWBpJEfT1SzmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
	b=d5L6StzhnjpPTUsq83+wVkzBafZdw8mp3cbT2878vXK3Xq5rCLBDz5sEhyxaPqAStcXF
	 +c+lDD+4GpiBDAvQUjh/KauwR1MqZHLoQ8OrOBqQUOOhhuZjtfoTV/oSbB/1rni0SsWXg
	 qVZmy0Y1kXTny8kCYmxJ9o4g8t3cCTiUye9JX9vLRgcOSzWZYQAQVfbsWy5lhGZmVZPgF
	 OqXFPu38veCMMYObu1KEIkGzO0BZXMd17YA64kZzsaiJ6iwzw5V8V5wgN0bEYuj3TTnJq
	 79NpQWSMdrO+ytVxcUoP31+tMFWdUEKirhbIDhQSNlKwVVxbchmJj/uBXbDKeh/kudA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R4mUxsSe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7txW47M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087F1606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R4mUxsSe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7txW47M
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7NnC5097756
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+lDCc4zpcJOWYFiK0E4tG5GI
	SNW+W5yY8TgVPx9M0Sc=; b=R4mUxsSeGHu5y+ca2dIUyjBYVK5OaEMP42QpOArB
	qriq2r2wblngpzAAoU9cW/cQT1+XbGpY9+KN+9uL+2wdPYMZCJh5erQAqlf9lGMo
	AkFgSRHxYWwA+Mzp4oNI8ZZ1/3j+3JH8aNI3TX8L6jgz6FJeMnEr7X9JQNJ8Xt6i
	qOpR3TwOxhj6FXgFXLyKmLegK4YVWse7lG2z3omm4o8Hthg+W/4fklwoqvEWxeR2
	xfgxlTziVqDWuj6c6K7J60Uxk12uV82z9wrABlS97rppDS/xPU+T/VMF81wcjg5S
	Qq2O1ZvOQu+E5ruwnXMRO3fpjMNJdduHa5853vH5bPMA5A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggtsw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:27 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso262977137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900067; x=1797504867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
        b=T7txW47MzPrhlEtDYGvQ17uc3iYRTHlyAdCJ6rJfQwU25Gv/ddjLyRRnpHpNdyexNB
         KUPhRDL3ToGradRPAB4dqw9PL5xUlWd4yK3wN8sQ/herTtYjGa8ni7UMUaUBtM4UyD6x
         KGZWOCmFRyF0vDUkQ9ZpyDIle3wTKlCEg9cUQ0IKxBG6L6OlprwtqfRl9e+C6AY4TRoh
         oYphFTeeQJIK16Nk1nklSnBo1Lb5ca34CEPGaQzg1VwT/mFk/BY+1pRlbcYpuZLEP/hC
         SGf32FKWWQnehE2s881vYuC8dSd512w26FnvbEw124EWibIQI8BFhONq+J7yvJ9E+Dxx
         574A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900067; x=1797504867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lDCc4zpcJOWYFiK0E4tG5GISNW+W5yY8TgVPx9M0Sc=;
        b=zP5YBJ2G5rpz7YNyY7gwuDpTmSWlAnn4NSBJi6C83xipcps8+GU9zYJpIUgqRkbq4B
         KS0be0YCdNFYE1xY7jiimdKAjSklmz/LXgsnEVhK/h+jO+Py/YBJbOtvEa3+67ItFExN
         yW3DYjBIbeGbIsPgNhkRnX8ORw2UWyXhX/d6SBkRs9bM/YZ1XPkNEDlL92+oCj5/0W/1
         zM60IUxOsJo8ST1vFEIEmyiWTmbD1QAbLsv55qB57/Tp13Bu5RXinUMNz74HXxcMYNfJ
         RePyXjgkwpjqemVKFVZGOeYeY3rNK81G4LTl3yMVonuSD5lOnu7z15BE0/f9x1of4QSO
         AcsQ==
X-Forwarded-Encrypted: i=1; AL+hErGxHAJYYOvZoEqDJmBBo+FCIVihL4pe8cQSfFiTvqBz9xLRrtaYOfPVK4djbLpp/kZCUac7NlMk3DVf146F@vger.kernel.org
X-Gm-Message-State: AB4q+uHII5dQgltMsGvwxWWoPcK3dYiMCRBe9L1dpc8i2JsmxU8WLtGo
	yJxU68tjTCv166SG1qEtGGQJME34nZueCoKELavROR1eXxbf/MXXG6vZb2pnofT8rhJKhYcUnSs
	3D7363yr7qVEIN9USkdAr2jGPLox+HnoLRdN6zCQu3ddDmKV4VXIhz0qbhLNe7GDf20Qi
X-Gm-Gg: AZFdTZdL/c7Vcl8YwlkI94rOhLmQjF9hWwhKNaze4wej4xHWS3nTqEkBBQ6Fz2002jj
	j1mUNKEEfZqk+uSF5nwZQB8yLbSw/7M12py9ujKSYnmUqvLi9fRU7NTmyItQKJTNr6JYBfHDQ6e
	M0iTkoMGQa1k9VMEzL43DKktdiiyX38JD6OxSYc8GLA+6mPOoe99VIeTBB65/JWjLgLFTlZttvH
	1qZpQuwHwVKjGgaVNFOxyWtJbvnE9EgyF1EaoeFtTgczHGGQdiMFu/+w5mvUb8Q/L2n3sngAPYk
	rjjYmmxI1MW4sXly1uNA8GqASNVpsyrQAUmZw9uD1pWKH+5morvxAs8Bhj/AjhEUB2aa2zOd6Wo
	5+mNsg3dMQ1xX7swUObjfQj4UbiwMQs0Vqnw43ffTwUqRaFaAmB7H2yGRpb1yiGs=
X-Received: by 2002:a05:6102:8091:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db48f49ad3mr2993789137.20.1796900066934;
        Thu, 10 Dec 2026 02:54:26 -0800 (PST)
X-Received: by 2002:a05:6102:8091:b0:7db:1b35:5dee with SMTP id ada2fe7eead31-7db48f49ad3mr2993776137.20.1796900066305;
        Thu, 10 Dec 2026 02:54:26 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a338d12sm12317009f8f.56.2026.12.10.02.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:25 -0800 (PST)
Date: Thu, 10 Dec 2026 12:54:24 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] arm64: dts: qcom: Split HP EliteBook X G2q into a
 common dtsi
Message-ID: <wglvzse2jqe2g7ihfnn4injbo3ieh32c4e63mkcb2v5pqe5bza@wwt5d5ab4ick>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
X-Proofpoint-ORIG-GUID: 7pqtqRVuF4U45lB4Ji4G8riTcEi-Px7d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX7RO7eZ81hw6r
 6ZcnLoKmU4enPuKYgzK1x3m6FlX4qT5TiVzTfigbcs780AxiQybiDWTuex34qDJap6YzMH/ZqSs
 c1lcYMnf00leZBslLq8adjFxfLe2nWNn72C158KCBnVSkBHFTFOY32Z4Ab2aDCKCpq05nR5/6Rg
 obd4kWRkoM+XxZf0yQXzRYyhhr10AO9TfHQxX7NgFtv8HnyxyrGK4ZUdWZYwuOxIIFSMiT8Gx3l
 OYufQpvKs1UMr8yE7PjYd7GcVxfK4SmDLCLHwSBEzOlOVNCV4zuXpmVbePYJaos+DEgqhFnEVqH
 jSobIPvaerQ/cA83keteonwu3b9puMfcfQhSXTx1fBB5DOK6bJCQRaHMK/JBnGcyqpQY6pX78nr
 zDY3VSOY74If2iwIBq25RZCPK6MwK1DnT/NznjNWHT0I6EehnOVmmWsE+d4qcygpokF+lAbzknP
 4Vvk9lzhLYEwKlBnkgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXwzXS8eD20MCs
 eOjKVKCpvSxTuc6Atid7hSPDBVj5R/McWHbNhwnoRd/xfblukxV5h9OVpfMx9djPKoQea3JhFSJ
 CuS7YWftvSqHPS01BafrFAnCQaCtDlA=
X-Proofpoint-GUID: 7pqtqRVuF4U45lB4Ji4G8riTcEi-Px7d
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a84e3 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=UZVSjtFwbi6gqcbjNN8A:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-11-30 19:19:10, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI will also be available with the Kalambo
> (X2P42100) SoC, which shares the same board design.  Move all
> SoC-independent description into a new x2-hp-elitebook-x-g2q.dtsi,
> leaving only the SoC include, model and compatible string in the board
> file.  Label the panel node so the per-variant files can override it.
> 
> No functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
